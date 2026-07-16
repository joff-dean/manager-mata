# Manager Mata agent instructions

## Scope

- This repository is the management Wiki for sibling Git repositories under
  `F:/git`.
- Read sibling repositories when a Wiki refresh requires evidence, but write
  only inside `F:/git/manager-mata` unless the user explicitly requests a
  project change.
- Treat every direct child directory of `F:/git` containing `.git` as a
  project. Exclude `manager-mata` from project discovery.

## Safety

- Never read or copy `.env`, `local.properties`, credentials, tokens, private
  keys, job artifacts, logs, or editor-specific secrets.
- Exclude `.git`, `node_modules`, `build`, `dist`, `.gradle`, `.kotlin`,
  `.idea`, `.codex-staging`, `jobs`, and generated binaries from analysis.
- Prefer committed files from `git ls-files`. If a repository has no commits,
  label conclusions as provisional and inspect only safe source and document
  files needed for the summary.
- Never push, publish, deploy, or modify remotes as part of a Wiki refresh.

## Source of truth

- Code behavior, build commands, dependencies, and detailed architecture are
  owned by each project repository.
- Manager Mata stores concise status, cross-project knowledge, decisions, and
  links back to project-owned documentation.
- Do not duplicate long README sections or source code in the Wiki.
- Every generated project summary must record `source_commit`, `worktree`, and
  `last_reviewed` in its frontmatter.

## Editing rules

- In `Projects/*.md`, an agent may update frontmatter fields and content only
  between `manager-mata:auto:start` and `manager-mata:auto:end` markers.
- Preserve `수동 메모` and `다음 작업` sections exactly unless the user asks
  to edit them.
- `_Generated/` may be replaced mechanically by scripts.
- Decisions belong in `Decisions/` and use `Templates/decision.md`.
- Write concise Korean prose. Keep commands, paths, identifiers, and code in
  their original form.
- State uncertainty instead of inferring implementation that is not supported
  by repository evidence.

## Refresh workflow

1. Run `tools/update-index.ps1`.
2. Inspect repository status and the latest committed documentation and
   manifests.
3. Compare the current commit with `source_commit` in each project note.
4. Update only projects whose evidence changed or whose note is stale.
5. Re-run `tools/update-index.ps1` and review `git diff` in this repository.
6. Report which projects changed, what evidence was used, and any uncertainty.
