---
type: project
name: DubMata
status: foundation
repo_path: F:/git/dub-mata
stack:
  - Android
  - Kotlin
  - Jetpack Compose
source_commit: 4db0a16
worktree: dirty
last_reviewed: 2026-07-17
docs_health: good
tags:
  - project
  - android
  - privacy
---

# DubMata

<!-- manager-mata:auto:start -->
## 자동 요약

Android 10 이상에서 허용된 미디어 재생 오디오를 캡처하고 음성을 인식·번역해
사용자 제어 자막 오버레이로 표시하기 위한 프로토타입입니다.

### 계획된 파이프라인

```text
PlaybackCapture -> AudioFrame -> SpeechRecognizer -> TranscriptSegment
    -> TranscriptStabilizer -> Translator -> CaptionOverlay
```

### 핵심 경계

- 매 세션 사용자의 MediaProjection 동의 필요
- 앱이 캡처를 거부하거나 DRM으로 보호된 오디오는 우회하지 않음
- 원본 오디오를 기본적으로 디스크에 저장하지 않음
- 로그에 전체 자막이나 원본 오디오를 기록하지 않음
- 마이크로 자동 전환하지 않음

### 빌드 및 검증

```powershell
cd F:\git\dub-mata
.\gradlew.bat testDebugUnitTest lintDebug assembleDebug
```

JDK 17과 Android SDK 36이 필요합니다. 첫 기준 커밋은 존재하지만 검토 시점에
작업 트리가 변경된 상태이므로 다음 갱신 때 구현 범위를 다시 확인해야 합니다.

### 원본 문서

- `F:/git/dub-mata/README.md`
- `F:/git/dub-mata/docs/architecture.md`
<!-- manager-mata:auto:end -->

## 수동 메모


## 다음 작업

- [ ] 현재 작업 트리 변경을 정리한 뒤 구현 상태를 다시 검토한다.
- [ ] 음성 인식 및 번역 공급자 선택을 결정 기록으로 남긴다.
