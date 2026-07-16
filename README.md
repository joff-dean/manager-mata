# Manager Mata

`F:/git` 아래의 여러 Git 프로젝트를 한곳에서 파악하기 위한 Obsidian 기반
개인 Wiki입니다. 프로젝트 코드는 각 저장소에 그대로 두고, 이 저장소에는
프로젝트 현황, 공통 결정, 운영 절차와 작업 기록을 보관합니다.

## 시작하기

1. Obsidian에서 `F:\git\manager-mata`를 Vault로 엽니다.
2. Core plugin에서 **Bases**, **Templates**, **Backlinks**를 활성화합니다.
3. `Home.md`를 시작 문서로 사용합니다.
4. 프로젝트 상태를 다시 수집하려면 PowerShell에서 다음 명령을 실행합니다.

```powershell
cd F:\git\manager-mata
.\tools\update-index.ps1
```

기본 명령은 Git 메타데이터만 빠르게 읽습니다. 커밋되지 않은 변경까지 정확히
확인해야 할 때는 상세 모드를 사용합니다. `F:` 드라이브에서는 저장소 수에
따라 상세 조회에 시간이 걸릴 수 있습니다.

```powershell
.\tools\update-index.ps1 -Detailed
```

LLM으로 문서 내용까지 갱신하려면 이 저장소에서 Codex를 실행하고
`Prompts/refresh-wiki.md`의 지침을 따르도록 요청합니다.

```powershell
cd F:\git\manager-mata
codex.cmd exec --sandbox workspace-write "Prompts/refresh-wiki.md 지침에 따라 Wiki를 갱신해줘"
```

## 문서 경계

- 프로젝트 README, 코드 구조, 빌드 설정의 원본은 각 프로젝트 저장소입니다.
- 이 Wiki에는 프로젝트 간 현황, 요약, 공통 결정과 운영 기록을 둡니다.
- `_Generated/`는 스크립트가 덮어쓸 수 있는 영역입니다.
- 프로젝트 노트의 `수동 메모`와 `다음 작업`은 사람이 관리합니다.
- 실제 자격 증명과 로컬 설정 파일은 Wiki나 LLM 입력에 포함하지 않습니다.

## 주요 위치

- `Home.md`: 전체 대시보드
- `Projects/`: 프로젝트별 요약과 수동 메모
- `Projects.base`: 프로젝트 속성 기반 Obsidian Base
- `Decisions/`: 여러 프로젝트에 영향을 주는 결정 기록
- `Runbooks/`: 반복 운영 절차
- `Daily/`: 날짜별 작업 기록
- `Templates/`: 새 문서 템플릿
- `_Generated/`: 자동 생성 결과
- `tools/`: 로컬 관리 스크립트
