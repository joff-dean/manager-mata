---
type: project
name: Read Mata
status: prototype
repo_path: F:/git/read-mata
stack:
  - Android
  - Kotlin
  - Jetpack Compose
source_commit: bdd8d8f
worktree: dirty
last_reviewed: 2026-07-17
docs_health: partial
tags:
  - project
  - android
---

# Read Mata

<!-- manager-mata:auto:start -->
## 자동 요약

관심 있는 RSS 2.0 또는 Atom 피드의 최신 글을 읽기 큐로 만들고 Android
TTS로 들려주는 개인 라디오 프로토타입입니다.

### 현재 구현

- HTTPS 피드 입력과 최신 항목 로딩 및 중복 제거
- 제목과 요약의 HTML 정리 및 XML 외부 엔티티 차단
- 한국어 Android TTS 연속 재생
- 재생, 일시정지, 다음 글과 오디오 포커스 처리
- Jetpack Compose 기반 화면

### 구조

```text
HTTPS RSS/Atom
    -> HttpFeedSource
    -> RssAtomParser + HtmlText
    -> FeedItem queue
    -> TextChunker
    -> Android TextToSpeech
    -> Compose UI
```

### 빌드 및 검증

```powershell
cd F:\git\read-mata
.\gradlew.bat testDebugUnitTest assembleDebug
```

JDK 17과 Android SDK 36이 필요합니다. 검토 시점에 작업 트리가 변경된
상태이므로 이 요약의 구현 현황은 다음 커밋 후 다시 확인해야 합니다.

### 원본 문서

- `F:/git/read-mata/README.md`
<!-- manager-mata:auto:end -->

## 수동 메모


## 다음 작업

- [ ] 현재 작업을 기준 커밋으로 정리한 뒤 Wiki 요약을 다시 검토한다.
- [ ] 코드와 함께 유지할 `docs/architecture.md` 필요성을 검토한다.
