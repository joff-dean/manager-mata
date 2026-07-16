[CmdletBinding()]
param(
    [string]$WorkspaceRoot = (Split-Path -Parent (Split-Path -Parent $PSScriptRoot)),

    [switch]$Detailed
)

$ErrorActionPreference = 'Stop'
$managerRoot = Split-Path -Parent $PSScriptRoot
$outputPath = Join-Path $managerRoot '_Generated\project-index.md'

function Invoke-RepositoryGit {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Repository,

        [Parameter(Mandatory = $true)]
        [string[]]$Arguments
    )

    $safePath = $Repository.Replace('\', '/')
    $previousPreference = $ErrorActionPreference

    try {
        $ErrorActionPreference = 'Continue'
        $result = & git -c "safe.directory=$safePath" -C $Repository @Arguments 2>&1
        $exitCode = $LASTEXITCODE
    }
    finally {
        $ErrorActionPreference = $previousPreference
    }

    if ($exitCode -ne 0) {
        return $null
    }

    return @($result | ForEach-Object { $_.ToString() })
}

function Get-RepositoryHead {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Repository
    )

    $gitMarker = Join-Path $Repository '.git'
    if (Test-Path -LiteralPath $gitMarker -PathType Container) {
        $gitDirectory = $gitMarker
    }
    else {
        $markerText = [System.IO.File]::ReadAllText($gitMarker).Trim()
        if ($markerText -notmatch '^gitdir:\s*(.+)$') {
            return @{ Branch = 'unknown'; Commit = 'unavailable' }
        }

        $gitDirectory = $Matches[1]
        if (-not [System.IO.Path]::IsPathRooted($gitDirectory)) {
            $gitDirectory = [System.IO.Path]::GetFullPath((Join-Path $Repository $gitDirectory))
        }
    }

    $headPath = Join-Path $gitDirectory 'HEAD'
    if (-not (Test-Path -LiteralPath $headPath)) {
        return @{ Branch = 'unknown'; Commit = 'unavailable' }
    }

    $head = [System.IO.File]::ReadAllText($headPath).Trim()
    if ($head -notmatch '^ref:\s*(.+)$') {
        $detachedCommit = if ($head -match '^[0-9a-fA-F]+$') {
            $head.Substring(0, [Math]::Min(7, $head.Length))
        }
        else {
            'unavailable'
        }
        return @{ Branch = 'detached'; Commit = $detachedCommit }
    }

    $referenceName = $Matches[1]
    $branch = Split-Path -Leaf $referenceName
    $referencePath = Join-Path $gitDirectory ($referenceName.Replace('/', '\'))
    $commit = $null

    if (Test-Path -LiteralPath $referencePath) {
        $commit = [System.IO.File]::ReadAllText($referencePath).Trim()
    }
    else {
        $packedRefsPath = Join-Path $gitDirectory 'packed-refs'
        if (Test-Path -LiteralPath $packedRefsPath) {
            $escapedReference = [regex]::Escape($referenceName)
            $packedLine = [System.IO.File]::ReadLines($packedRefsPath) |
                Where-Object { $_ -match "^([0-9a-fA-F]+)\s+$escapedReference$" } |
                Select-Object -First 1
            if ($packedLine -match '^([0-9a-fA-F]+)\s+') {
                $commit = $Matches[1]
            }
        }
    }

    $shortCommit = if ($commit) {
        $commit.Substring(0, [Math]::Min(7, $commit.Length))
    }
    else {
        'unborn'
    }

    return @{ Branch = $branch; Commit = $shortCommit }
}

$repositories = Get-ChildItem -LiteralPath $WorkspaceRoot -Directory -Force |
    Where-Object {
        $_.FullName -ne $managerRoot -and
        (Test-Path -LiteralPath (Join-Path $_.FullName '.git'))
    } |
    Sort-Object Name

$rows = foreach ($repository in $repositories) {
    if ($Detailed) {
        $statusLines = @(Invoke-RepositoryGit -Repository $repository.FullName -Arguments @(
            'status', '--porcelain=v2', '--branch'
        ))

        if ($statusLines.Count -eq 0) {
            $branch = 'unavailable'
            $commit = 'unavailable'
            $worktree = 'unknown'
        }
        else {
            $branchLine = $statusLines | Where-Object { $_ -match '^# branch\.head ' } | Select-Object -First 1
            $branch = if ($branchLine -match '^# branch\.head (.+)$') { $Matches[1] } else { 'unknown' }

            $commitLine = $statusLines | Where-Object { $_ -match '^# branch\.oid ' } | Select-Object -First 1
            $commit = if ($commitLine -match '^# branch\.oid ([0-9a-fA-F]+)$') {
                $Matches[1].Substring(0, [Math]::Min(7, $Matches[1].Length))
            }
            else {
                'unborn'
            }

            $worktreeLines = @($statusLines | Where-Object { $_ -notmatch '^# ' })
            $worktree = if ($worktreeLines.Count -gt 0) { 'dirty' } else { 'clean' }
        }
    }
    else {
        $head = Get-RepositoryHead -Repository $repository.FullName
        $branch = $head.Branch
        $commit = $head.Commit
        $worktree = 'not-checked'
    }

    [PSCustomObject]@{
        Name = $repository.Name
        Branch = $branch
        Commit = $commit
        Worktree = $worktree
        Readme = if (Get-ChildItem -LiteralPath $repository.FullName -File -Filter 'README*' -ErrorAction SilentlyContinue) { 'yes' } else { 'no' }
        Docs = if (Test-Path -LiteralPath (Join-Path $repository.FullName 'docs')) { 'yes' } else { 'no' }
    }
}

$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('---')
$lines.Add('type: generated-index')
$lines.Add('generated_at: ' + (Get-Date -Format 'yyyy-MM-ddTHH:mm:ssK'))
$lines.Add('---')
$lines.Add('')
$lines.Add('# Project index')
$lines.Add('')
$lines.Add('Generated by `tools/update-index.ps1`. Do not edit this file directly.')
$lines.Add('')
$lines.Add('| Project | Branch | Commit | Worktree | README | docs/ |')
$lines.Add('| --- | --- | --- | --- | --- | --- |')

foreach ($row in $rows) {
    $notePath = 'Projects/' + $row.Name
    $lines.Add('| [[' + $notePath + '|' + $row.Name + ']] | `' + $row.Branch + '` | `' + $row.Commit + '` | ' + $row.Worktree + ' | ' + $row.Readme + ' | ' + $row.Docs + ' |')
}

$lines.Add('')
if ($Detailed) {
    $lines.Add('`dirty` means that the repository has uncommitted or untracked files.')
}
else {
    $lines.Add('Worktree status was not checked. Run `tools/update-index.ps1 -Detailed` when needed.')
}

$outputDirectory = Split-Path -Parent $outputPath
if (-not (Test-Path -LiteralPath $outputDirectory)) {
    New-Item -ItemType Directory -Path $outputDirectory | Out-Null
}

$utf8WithoutBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllLines($outputPath, $lines, $utf8WithoutBom)

Write-Output "Updated $outputPath"
Write-Output ("Projects: " + @($rows).Count)
