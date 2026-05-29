# AGENTS.md

이 repo는 작은 앱/게임 산출물 repo다. 목표는 기능을 키우는 것이 아니라 Google Play 제출 가능한 최소 제품을 빠르게 완성하는 것이다.

## Working Rules

- 한국어로 답한다.
- 첫 목표는 설계 문서가 아니라 실행 가능한 빌드다.
- 사용자가 요청하지 않은 기능을 추가하지 않는다.
- 3일 안에 끝나지 않을 조짐이 보이면 기능을 늘리지 말고 범위를 자른다.
- 새 아키텍처나 추상화는 실제 중복이나 복잡성이 생기기 전에는 만들지 않는다.
- public repo가 될 수 있으므로 개인 정보, 계정 정보, 내부 전략, 민감한 기록을 남기지 않는다.

## Sensitive Information Policy

이 repo에는 민감한 정보를 절대 저장하지 않는다.

- API key, access token, password, private key, signing key, keystore, service account JSON, `.env` 파일을 커밋하지 않는다.
- Google Play Console 계정 정보, 결제/광고 계정 정보, 내부 계정 이메일, 복구 코드, 인증 코드, 개인 연락처를 문서나 로그에 남기지 않는다.
- 로컬 절대 경로, 사용자 홈 디렉터리 경로, 머신별 설정값은 필요할 때만 일반화해서 기록한다.
- 개발 로그와 README에는 재현 가능한 명령, 도구 버전, 공개 가능한 결정만 남긴다.
- 민감한 값이 필요하면 repo 밖의 로컬 파일이나 환경 변수로만 사용하고, 문서에는 placeholder만 적는다.
- 파일을 추가하거나 커밋하기 전에는 민감정보가 포함됐는지 확인한다.

## Completion Evidence

완료 판단은 말이 아니라 증거로 한다.

- 실행 가능한 Android 빌드
- 짧은 데모 영상 또는 캡처
- README 정리
- Google Play 제출 준비 상태 기록

## Reporting

작업 후에는 아래만 짧게 보고한다.

- 변경한 파일
- 실행한 검증
- 남은 문제
- 다음 1-3개 작업
