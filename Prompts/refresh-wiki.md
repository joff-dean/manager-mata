# Wiki 갱신 프롬프트

`AGENTS.md`를 먼저 읽고 다음 절차로 Manager Mata를 갱신한다.

1. `tools/update-index.ps1`을 실행해 `F:/git`의 Git 저장소를 확인한다.
2. 각 `Projects/*.md`의 `source_commit`과 실제 저장소의 현재 커밋을 비교한다.
3. 변경된 프로젝트만 README, 안전한 빌드 Manifest, `docs/`와 필요한 소스
   파일을 조사한다.
4. `.env`, `local.properties`, 로그, 빌드 결과, 의존성 디렉터리와 자격
   증명은 읽지 않는다.
5. 프로젝트 노트의 frontmatter와 자동 생성 마커 사이만 갱신한다.
6. 수동 메모와 다음 작업은 변경하지 않는다.
7. `tools/update-index.ps1`을 다시 실행하고 `git diff`를 검토한다.
8. 갱신한 프로젝트, 근거 파일, 불확실한 내용과 후속 검토 항목을 보고한다.

Wiki 갱신 중에는 형제 프로젝트의 코드를 수정하지 않는다.
