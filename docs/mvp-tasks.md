# Focus Bomb MVP Tasks

이 문서는 PRD를 실제 작업 단위로 쪼개 LLM이 한 Slice씩 실행하기 위한 체크리스트다.

제품 기준은 `docs/prd.md`를 우선한다.

## 실행 규칙

- 작업은 한 번에 한 Slice씩 진행한다.
- 각 Slice 시작 전 `목표 / 범위 / 제외 / 검증 / 보고` 계약을 확인한다.
- 가능한 경우 TDD 우선으로 진행한다.
- 실패하는 위젯 테스트 작성, 최소 구현, 검증, 정리 순서를 기본으로 한다.
- 체크박스는 구현 후가 아니라 검증 후에만 완료 처리한다.
- 검증 실패 시 체크하지 않고 실패 명령, 증상, 다음 조치를 해당 Slice에 짧게 기록한다.
- Slice 완료 보고는 변경 파일, 검증 결과, 남은 문제, 다음 작업 1-3개만 짧게 한다.
- Slice 완료마다 커밋한다.
- 커밋 전 `git status`, diff, 민감정보와 로컬 절대 경로 포함 여부를 확인한다.
- `docs/dev-log.md`에는 공개 가능한 짧은 진행 요약만 남긴다.
- 새 패키지를 추가할 때는 이유와 대체안을 이 문서에 짧게 남긴다.

## 기본 검증

각 Slice 완료 전 아래 검증을 기본으로 한다.

- `flutter analyze`
- `flutter test`
- 가능하면 에뮬레이터에서 `flutter run` 화면 확인

최종 제출 준비 Slice에서는 아래 검증을 추가한다.

- `flutter build appbundle`

## Slice 0: PRD와 작업 문서

상태: 완료

목표: MVP 제품 기준과 LLM 실행 규칙을 문서로 고정한다.

범위:

- [x] `docs/prd.md` 작성
- [x] `docs/mvp-tasks.md` 작성
- [x] 운영 규칙, Slice 목록, 검증 기준 기록
- [x] `docs/dev-log.md`에 문서 결정 요약
- [x] 검증 후 커밋

제외:

- 앱 기능 구현
- 의존성 추가
- README 갱신

검증:

- `flutter analyze`: 성공
- `flutter test`: 성공
- `flutter run`: Android 에뮬레이터가 연결되어 있지 않아 미실행

남은 문제:

- 없음

## Slice 1: 집중 타이머

상태: 완료

목표: Focus Bomb의 첫 기능으로 집중 타이머 시작, 중단, 완료 흐름을 만든다.

범위:

- [x] 25분 집중 시작
- [x] 1분 테스트 시작
- [x] `provider` 추가 및 Provider 상태 기반 화면 전환 구성
- [x] 집중 중 남은 시간 `MM:SS` 표시
- [x] `중단`을 누르면 확인 없이 시작 화면 복귀
- [x] 시간이 끝나면 완료 화면 표시
- [x] 핵심 흐름 위젯 테스트 작성
- [x] 검증 후 커밋

제외:

- 해체 미션
- 휴식 타이머
- 오늘 해체한 폭탄 수
- 알림
- 일시정지와 재개
- 진행 중 세션 복구
- 이미지 에셋 적용

검증:

- `flutter analyze`: 성공
- `flutter test`: 성공
- `flutter build apk --debug`: 성공
- `flutter run -d emulator-5554 --no-resident`: 성공
- ADB 스크린샷으로 시작 화면과 집중 중 화면 출력 확인

테스트 기준:

- 테스트용 짧은 duration을 주입해 완료 상태를 빠르게 검증한다.

의존성:

- 예정: `provider`
- 이유: PRD가 상태 관리를 Provider 기반으로 고정했고, 시작/집중/완료 화면 전환 상태를 앱 전역에서 단순하게 공유하기 위해 사용한다.
- 대체안: `setState`만으로 Slice 1은 구현할 수 있지만, Slice 2 이후 해체/휴식/카운트 흐름이 붙으면 상위 위젯 상태가 빠르게 커진다.

남은 문제:

- Slice 2에서 완료 화면 이후 `해체 시작` 흐름을 연결해야 한다.

## Slice 2: 해체 미션

상태: 완료

목표: 집중 완료 후 짧은 3단계 순서형 해체 미션을 만든다.

범위:

- [x] 집중 완료 후 해체 미션 진입
- [x] 3개 패널을 정해진 순서대로 탭
- [x] 오답 시 1단계 초기화
- [x] 해체 성공 화면 표시
- [x] 핵심 흐름 위젯 테스트 작성
- [x] 검증 후 커밋

제외:

- 실패 횟수
- 벌점
- 게임오버
- 랜덤 미션
- 복잡한 애니메이션

검증:

- `flutter analyze`: 성공
- `flutter test`: 성공
- `flutter run -d emulator-5554 --no-resident`: 성공

남은 문제:

- Slice 3에서 해체 성공 후 오늘 카운트 증가와 휴식 시작 흐름을 연결해야 한다.

## Slice 3: 오늘 카운트와 휴식

상태: 완료

목표: 해체 성공 보상과 5분 휴식 흐름을 완성한다.

범위:

- [x] 해체 성공 시 오늘 해체한 폭탄 수 증가
- [x] 날짜 기준 로컬 저장
- [x] 5분 휴식 타이머
- [x] 휴식 완료 후 다음 집중 대기 화면
- [x] 핵심 흐름 위젯 테스트 작성
- [x] 검증 후 커밋

제외:

- 장기 통계
- 계정 동기화
- 알림
- 백그라운드 서비스

검증:

- `flutter analyze`: 성공
- `flutter test`: 성공
- `flutter run -d emulator-5554 --no-resident`: 성공

의존성:

- 추가: `shared_preferences`
- 이유: 오늘 날짜와 카운트 같은 작은 로컬 값을 저장하기 위해 사용한다.
- 대체안: 파일 직접 저장은 Flutter 앱에서 관리 코드가 늘고, SQLite 계열은 현재 데이터 규모에 과하다.

남은 문제:

- Android 실행 중 `shared_preferences_android`의 향후 Kotlin Gradle Plugin 호환성 경고가 출력된다. 현재 debug 빌드와 실행은 성공했다.

## Slice 4: 내부 테스트용 휴식 흐름과 최소 리팩토링

상태: 완료

목표: 휴식 흐름을 개발/내부 테스트에서 빠르게 확인할 수 있게 한다.

범위:

- [x] 내부 테스트용 1분 휴식 시작 버튼 추가
- [x] 사용자용 5분 휴식 흐름 유지
- [x] 5분 휴식과 1분 테스트 휴식이 같은 휴식 타이머 경로를 사용하도록 최소 리팩토링
- [x] PRD 기준에 맞춰 화면별 파일 분리 구조 적용
- [x] 핵심 흐름 위젯 테스트 갱신
- [x] 검증 후 커밋

제외:

- 비주얼/문구 폴리시
- 이미지 생성/적용
- Play 제출용 캡처
- 알림/백그라운드/세션 복구

검증:

- `flutter analyze`: 성공
- `flutter test`: 성공
- `flutter run -d emulator-5554 --no-resident`: 성공

남은 문제:

- Android 실행 중 `shared_preferences_android`의 향후 Kotlin Gradle Plugin 호환성 경고가 출력된다. 현재 debug 빌드와 실행은 성공했다.
- 공개 제출 전 `1분 휴식 테스트` 버튼 노출 유지 여부를 다시 판단해야 한다.

## Slice 5: 비주얼/문구 폴리시

상태: 완료

목표: 기능이 동작하는 MVP 화면을 차분한 포커스 앱 톤으로 정리한다.

범위:

- [x] `01-calm-desk-defuse` 톤을 기준으로 색상과 화면 밀도 정리
- [x] 실제 폭발물처럼 보이지 않는 토이/퍼즐 장치 표현 유지
- [x] 한국어 기능 중심 문구 정리
- [x] 핵심 화면 캡처를 `docs/screenshots`에 보관
- [x] 검증 후 커밋

제외:

- 새 이미지 생성/적용
- 복잡한 애니메이션
- 스토어용 최종 그래픽 디자인

검증:

- `dart format lib test`: 성공
- `flutter analyze`: 성공
- `flutter test`: 성공
- `flutter run -d emulator-5554 --no-resident`: 성공
- `docs/screenshots/*.png`: 7개 핵심 화면 캡처 저장, 각 1080 x 1920 PNG
- 에뮬레이터 화면 확인: 시작, 집중 중, 집중 완료, 퍼즐 해체, 퍼즐 완료, 휴식 중, 휴식 완료 확인

남은 문제:

- Android 실행 중 `shared_preferences_android`의 향후 Kotlin Gradle Plugin 호환성 경고가 출력된다. 현재 debug 빌드와 실행은 성공했다.
- 공개 제출 전 `1분 테스트 시작`과 `1분 휴식 테스트` 버튼 노출 유지 여부를 다시 판단해야 한다.

## Slice 6: 이미지 생성과 적용

상태: 완료

목표: MVP 톤에 맞는 안전한 이미지 후보를 생성하고, 필요한 최소 범위로 앱 또는 제출 자료에 반영한다.

사전 준비:

- [x] 이미지 생성 프롬프트 리서치 결과 저장: `docs/art/slice-6-image-prompt-research.md`

범위:

- [x] `01-calm-desk-defuse` 방향의 이미지 후보 생성
- [x] 실제 폭발물처럼 보이지 않는지 확인
- [x] 선택한 이미지를 앱 에셋 또는 제출용 자료에 최소 반영
- [x] 이미지 용도와 선택 이유를 `docs/art/README.md`에 기록
- [x] 검증 후 커밋

제외:

- 새 게임 기능
- 복잡한 애니메이션
- 스토어용 최종 그래픽 전면 제작
- 민감정보가 들어간 이미지 또는 메타데이터

검증:

- `sips` 크기/알파 확인: 512px Play 아이콘 후보와 Android mipmap 아이콘 모두 크기 정상, alpha 포함
- `flutter analyze`: 성공
- `flutter test`: 성공
- `flutter build apk --debug`: 성공
- 보정: `assets/icons/*.png` 16개를 Flutter asset으로 등록하고 앱 화면 헤더/버튼/퍼즐 패널에 적용
- 보정: `dart format lib test`: 성공
- 보정: `flutter analyze`: 성공
- 보정: `flutter test`: 성공
- 보정: `flutter build apk --debug`: 성공
- 보정: `flutter run -d emulator-5554 --no-resident`: 성공
- 보정: `docs/screenshots/*.png` 7개 핵심 화면 캡처 갱신
- 투명 배경 보정: chroma-key 원본을 alpha PNG로 변환하고 `assets/icons/*.png` 16개가 256 x 256, alpha 포함, 네 모서리 alpha 0임을 확인

남은 문제:

- Google Play Console 업로드 전 실제 마스크와 표시 결과를 최종 확인해야 한다.

보정 기록:

- 최초 완료 판단은 `앱 또는 제출 자료`를 런처/스토어 아이콘 중심으로 좁게 해석해 앱 내부 아이콘 적용을 빠뜨렸다.
- `docs/art/slice-6-in-app-icon-prompts.md`에 16개 앱 내부 아이콘 생성 프롬프트와 파일 매핑을 추가했다.
- `assets/icons`를 Flutter asset으로 등록하고 현재 화면에서 쓰던 Material icon 대부분을 이미지 asset으로 교체했다.
- 배경이 있는 인앱 아이콘은 단색 chroma-key 원본을 다시 생성한 뒤 투명 PNG로 보정했다.

재발 방지:

- 이미지 관련 Slice에서는 `런처/스토어 아이콘`과 `앱 내부 아이콘`을 별도 완료 조건으로 둔다.
- `앱 아이콘`이라는 표현만 있으면 home launcher icon인지, Flutter 화면 내부 이미지 icon인지 먼저 분리한다.
- 완료 보고 전에 “생성했다”와 “실제 앱에서 렌더링된다”를 별도 증거로 확인한다.
- 투명 배경이 필요한 bitmap 자산은 “투명 PNG인지”와 “모서리 alpha가 0인지”를 별도 검증으로 둔다.

## Slice 7: 내부 테스트 제출 준비

상태: 완료

목표: Google Play 내부 테스트 제출에 필요한 최소 준비 상태를 만든다.

범위:

- [x] README 현재 상태 갱신
- [x] 기본 스토어 메타 초안 작성
- [x] 핵심 화면 캡처 정리
- [x] repo 밖 서명 키와 비밀번호로 release signing 설정 확인
- [x] `flutter build appbundle`로 서명된 AAB 생성 확인
- [x] 제출 준비 상태 기록
- [x] 검증 후 커밋

제외:

- 광고/결제 설정
- 계정 기능
- 개인정보를 repo에 저장하는 작업
- 실제 Play Console 업로드 자동화

검증:

- `flutter analyze`
- `flutter test`
- `flutter build appbundle`
- 생성된 AAB가 release signing 설정을 사용했는지 확인
- 가능하면 에뮬레이터 `flutter run`

남은 문제:

- 실제 Play Console 업로드 전에는 임시 검증 키가 아니라 안정적으로 보관할 repo 밖 upload key를 사용해야 한다.
- 내부 테스트 빌드에서 `1분 테스트 시작`과 `1분 휴식 테스트` 버튼을 계속 노출할지 결정해야 한다. Slice 8에서 숨김으로 결정했다.

완료 증거:

- README에 현재 상태, release AAB 빌드 방법, 제출 준비 자료 링크를 추가했다.
- `docs/play-store-metadata.md`에 기본 스토어 메타, 캡처 목록, 데이터 안전성 초안을 정리했다.
- `docs/internal-test-readiness.md`에 AAB, signing, 검증 결과, 남은 결정을 기록했다.
- release signing은 `FOCUSBOMB_KEY_PROPERTIES`가 가리키는 repo 밖 properties 파일을 사용하도록 설정했다.
- `flutter analyze`: 성공, `No issues found!`
- `flutter test`: 성공, `All tests passed!`
- `flutter build appbundle --release`: 성공, `build/app/outputs/bundle/release/app-release.aab` 생성
- `jarsigner -verify -certs build/app/outputs/bundle/release/app-release.aab`: 성공, `jar verified`
- `flutter run -d emulator-5554 --no-resident`: 성공, debug APK 설치 및 실행 확인

## Slice 8: Play Console 내부 테스트 업로드

상태: 완료

목표: 최종 upload key로 빌드한 AAB와 Play Store 제출 자산을 준비하고, 사용자가 Play Console에서 필요한 계정/정책 결정을 한 뒤 내부 테스트 트랙 업로드 결과와 남은 차단점을 기록한다.

진행 방식:

- 필요한 확인은 한 번에 묻지 않고 단계마다 하나씩 질문한다.
- 사용자가 결정해야 하는 계정, 정책, 연락처, 비밀값, 최종 업로드 클릭은 Codex가 대신 확정하지 않는다.
- Codex는 로컬 빌드, 자산 준비, 입력 문구 초안, 검증, 콘솔 경고 해석을 맡는다.
- 각 단계는 사용자 확인, 실행, 검증, 체크 순서로 진행한다.

범위:

- [x] Play Console 등록 유형 확인: 앱
- [x] 앱 이름, package name, version, targetSdk 확인: `Focus Bomb`, `io.github.karais89.focusbomb`, `1.0.0+1`, targetSdk `36`
- [x] 최종 upload key 사용 방식 확인: 새 repo 밖 upload key
- [x] repo 밖 signing properties로 release AAB 재생성 및 서명 검증
- [x] 내부 테스트용 `1분 테스트 시작`과 `1분 휴식 테스트` 버튼 숨김 결정 및 반영
- [x] Play Store 업로드용 이미지 준비: 512px 앱 아이콘, 휴대폰 스크린샷, 1024 x 500 feature graphic
- [x] Play Console 입력용 스토어 문구와 릴리스 노트 최종 점검
- [x] 사용자 Play Console 업로드 결과 또는 오류를 기록
- [x] 남은 차단점과 다음 제출 단계를 `docs/internal-test-readiness.md`에 갱신

제외:

- Play Console 계정 생성, 결제, 본인 인증 대행
- keystore, 비밀번호, 계정 이메일, 개인 연락처를 repo에 저장하는 작업
- 개인정보 처리방침, 데이터 안전성, 타깃 연령 답변을 사용자 확인 없이 확정하는 작업
- 프로덕션 공개 제출
- Play Console 업로드 자동화

질문 게이트:

1. 앱을 Play Console에서 `앱`으로 등록할지 `게임`으로 등록할지 확인한다.
2. 최종 upload key를 새로 만들지 기존 키를 쓸지 확인한다.
3. 내부 테스트용 1분 버튼을 유지할지 숨길지 확인한다.
4. Play Store 이미지를 현재 후보 기반으로 보정할지 새로 만들지 확인한다.
5. 피드백 채널, 타깃 연령, 개인정보 처리방침 URL처럼 공개/정책성 항목은 해당 단계에서 사용자에게 확인한다.

검증:

- `flutter analyze`
- `flutter test`
- 최종 signing properties를 지정한 `flutter build appbundle --release`
- `jarsigner -verify -certs build/app/outputs/bundle/release/app-release.aab`
- Play Store 이미지 크기와 alpha 조건 확인
- 가능하면 에뮬레이터 `flutter run`

남은 문제:

- 최종 upload key 백업과 Play Console 계정/정책 항목은 repo 밖에서 관리해야 한다.
- 프로덕션 검토 전 스토어 등록정보 이미지/설명과 앱 콘텐츠 정책 항목을 Play Console에서 완료해야 한다.

완료 증거:

- `docs/art/generated/focus-bomb-play-icon-512.png`: 512 x 512 앱 아이콘 후보
- `docs/art/generated/focus-bomb-feature-graphic-1024x500.jpg`: 1024 x 500 feature graphic 후보, alpha 없음
- `docs/screenshots/*.png`: 실제 Android 에뮬레이터 캡처 기반 7개 휴대폰 스크린샷, 각 1080 x 1920 PNG, alpha 없음
- `docs/play-store-metadata.md`: Play Console 입력용 스토어 문구와 `<ko-KR>` 릴리스 노트 최종 점검 완료
- Play Console internal test track: 활성, 최신 출시 버전 `1.0.0+1`

완료 기준:

- 최종 upload key로 서명된 AAB가 준비된다.
- Play Store 업로드용 필수 이미지가 준비된다.
- 사용자가 Play Console 내부 테스트 트랙에 AAB를 업로드했거나, 업로드 차단 오류가 기록된다.
- 콘솔 기준 남은 차단점과 다음 조치가 `docs/internal-test-readiness.md`에 기록된다.
