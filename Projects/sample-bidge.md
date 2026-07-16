---
type: project
name: Sample Bidge
status: prototype
repo_path: F:/git/sample-bidge
stack:
  - Node.js
  - TypeScript
  - Telegraf
source_commit: d9e6089
worktree: dirty
last_reviewed: 2026-07-17
docs_health: good
tags:
  - project
  - automation
  - security
---

# Sample Bidge

<!-- manager-mata:auto:start -->
## 자동 요약

Telegram 메시지로 소프트웨어 제작을 요청하면 로컬 PC에서 Codex CLI 작업을
실행하고, 빌드 산출물과 소스 ZIP을 반환하는 개인용 봇입니다.

### 현재 구현

- 허용된 Telegram 사용자만 요청 가능
- 요청별 격리 작업 폴더와 메모리 기반 작업 큐
- 동시 실행 수, 제한시간, 산출물 크기 제한
- `/status`, `/cancel` 명령
- Codex `workspace-write` 샌드박스 실행
- 빌드 산출물 탐지와 소스 ZIP 생성

### 보안 경계

신뢰하는 개인 사용자용 MVP이며 공개 다중 사용자 서비스로 사용하지 않습니다.
공개 운영 전에는 작업별 컨테이너, 영구 큐, 사용량 제한, 감사 로그와 별도
비밀 관리가 필요합니다.

### 빌드 및 검증

```powershell
cd F:\git\sample-bidge
npm.cmd run check
```

Node.js 20 이상이 필요합니다. 실제 `.env` 값은 Wiki와 LLM 분석 대상에서
제외합니다. 검토 시점에 README와 환경 변수 예제에 미커밋 변경이 있습니다.

### 원본 문서

- `F:/git/sample-bidge/README.md`
- `F:/git/sample-bidge/.env.example`에는 변수 이름과 예시만 존재해야 합니다.
<!-- manager-mata:auto:end -->

## 수동 메모


## 다음 작업

- [ ] 작업 트리 변경을 검토하고 기준 커밋을 갱신한다.
- [ ] 공개 사용 가능 범위를 넓히기 전에 위협 모델을 별도 문서화한다.
