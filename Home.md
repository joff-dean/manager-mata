---
type: dashboard
tags:
  - manager-mata
  - dashboard
---

# Manager Mata

`F:/git` 작업공간의 프로젝트 현황과 공통 지식을 관리하는 시작 화면입니다.

## 프로젝트 현황

![[Projects.base]]

스크립트가 수집한 Git 상태는 다음 문서에서 확인할 수 있습니다.

![[project-index]]

## 프로젝트

- [[Projects/read-mata|Read Mata]]
- [[Projects/sample-bidge|Sample Bidge]]
- [[Projects/dub-mata|DubMata]]
- [[Projects/grok-build-mata|Grok Build Mata]]

## 관리 영역

- [[Inbox]]
- [[Decisions/README|공통 결정]]
- [[Runbooks/README|운영 절차]]
- [[Daily/README|작업 기록]]

## 갱신 명령

```powershell
cd F:\git\manager-mata
.\tools\update-index.ps1
```

LLM 문서 갱신 절차는 [[Prompts/refresh-wiki|Wiki 갱신 프롬프트]]를 사용합니다.
