# 개발 로그

## 2026-05-30

### 시간순 요약

- [문서] Slice 4를 내부 테스트용 1분 휴식 흐름과 최소 리팩토링으로 재정의하고, 기존 비주얼/문구 작업과 이미지 작업을 뒤 Slice로 이동했다.
- [앱] 해체 성공 화면에 내부 테스트용 `1분 휴식 테스트` 버튼을 추가했다.
- [앱] 사용자용 5분 휴식과 내부 테스트용 1분 휴식이 같은 휴식 타이머 경로를 사용하도록 정리했다.
- [앱] PRD의 화면별 파일 분리 기준에 맞춰 앱 시작점, 상태 모델, 화면 파일을 분리했다.
- [검증] Slice 4 위젯 테스트, 정적 분석, Android 에뮬레이터 실행을 통과했다.
- [UI] Slice 5로 `01-calm-desk-defuse` 기준의 차분한 색상과 공통 화면 밀도를 적용했다.
- [UI] 앱 문구를 `오늘 완료`, `퍼즐 해체`, `토이 패널` 중심으로 정리해 실제 폭발물 연상을 줄였다.
- [문서] README, PRD, 제품 브리프의 카운트와 퍼즐 표현을 현재 앱 문구와 맞췄다.
- [검증] 배너 없는 핵심 화면 7개를 `docs/screenshots`에 저장하고, 정적 분석, 위젯 테스트, Android 에뮬레이터 실행을 통과했다.
- [아트] Slice 6로 토마토형 집중 타이머와 체크 모양 토이 퍼즐을 결합한 아이콘 후보를 생성했다.
- [앱] 선택 이미지를 512px 제출용 후보와 Android 런처 아이콘 리소스에 최소 반영했다.
- [검증] Slice 6 아이콘 크기/알파 확인, 정적 분석, 위젯 테스트, debug APK 빌드를 통과했다.
- [아트] Slice 6 보정으로 앱 내부에서 실제 사용하는 16개 이미지 아이콘 세트를 생성했다.
- [앱] 화면 헤더, 버튼, 퍼즐 패널, 오늘 완료 카운트에 `assets/icons` 이미지를 연결했다.
- [문서] 런처/스토어 아이콘과 앱 내부 아이콘을 분리해 확인하는 재발 방지 기준을 기록했다.
- [아트] 앱 내부 아이콘 배경을 chroma-key 제거 방식으로 투명 PNG로 보정했다.
- [검증] 16개 인앱 아이콘이 alpha를 포함하고 네 모서리가 투명한지 확인했다.
- [출시] Slice 7로 README, 기본 스토어 메타 초안, 내부 테스트 제출 준비 상태를 정리했다.
- [출시] release signing이 repo 밖 properties 파일을 통해서만 동작하도록 설정했다.
- [검증] repo 밖 임시 서명 키로 release AAB 생성, AAB 서명 검증, Android 에뮬레이터 실행을 통과했다.
- [출시] Slice 8을 시작하고 Play Console 등록 유형을 앱으로 확정했다.
- [출시] 실제 업로드용 upload key를 repo 밖에 새로 만들고 release AAB를 다시 생성했다.
- [검증] 새 upload key로 생성한 AAB의 서명 검증과 upload certificate 지문 확인을 통과했다.
- [앱] 내부 테스트용 `1분 테스트 시작`과 `1분 휴식 테스트` 버튼을 숨겼다.
- [검증] 테스트 버튼 제거 후 정적 분석, 위젯 테스트, release AAB 생성, AAB 서명 검증을 통과했다.
- [아트] Play Store feature graphic 후보를 생성하고 1024 x 500 JPG로 저장했다.
- [출시] 실제 Android 에뮬레이터 화면에서 7개 핵심 화면을 다시 캡처하고 1080 x 1920 PNG로 정리했다.
- [출시] Play Console 입력용 스토어 문구와 `<ko-KR>` 릴리스 노트를 최종 점검했다.
- [출시] Play Console 내부 테스트 트랙에 AAB를 업로드하고 최신 출시 버전 `1.0.0+1` 활성 상태를 확인했다.

### 결정

- `1분 휴식 테스트`는 개발/내부 테스트용 흐름으로 기록하고, PRD의 사용자용 MVP 흐름에는 추가하지 않는다.
- 기존 비주얼/문구 폴리시는 Slice 5로 미루고, 이미지 생성과 적용은 Slice 6으로 분리한다.
- 화면 카운트 문구는 `오늘 해체 n개` 대신 `오늘 완료 n회`로 둔다.
- 앱 내부 해체 미션 표현은 `퍼즐 해체`와 `토이 패널`을 사용한다.
- Slice 6 최초 완료 판단은 앱 내부 아이콘을 빠뜨렸으므로 보정 커밋으로 바로잡는다.
- Slice 6 보정 이후 이미지 적용 판단은 `런처/스토어 아이콘`과 `앱 내부 아이콘`을 분리한다.
- release signing은 `FOCUSBOMB_KEY_PROPERTIES`로 repo 밖 properties 파일을 지정하는 방식으로 둔다.
- 현재 AAB 검증은 임시 키로 signing 경로를 확인한 것이며, 실제 Play 업로드 전에는 안정적으로 보관할 upload key를 사용한다.
- 실제 upload key는 private repo 안이 아니라 git repo 밖 private signing directory에 둔다.
- Play Console 내부 테스트 빌드도 실제 사용자 흐름만 보이도록 1분 테스트 버튼은 숨긴다.

### 검증 결과

- [앱] `dart format lib test`: 성공
- [앱] `flutter analyze`: 성공, `No issues found!`
- [앱] `flutter test`: 성공, `All tests passed!`
- [앱] `flutter run -d emulator-5554 --no-resident`: 성공, debug APK 설치 및 실행 확인
- [앱] Android 실행 중 `shared_preferences_android`의 향후 Kotlin Gradle Plugin 호환성 경고가 출력됐으나 현재 빌드와 실행은 성공했다.
- [앱] `dart format lib test`: 성공, `Formatted 14 files (0 changed)`
- [앱] `flutter analyze`: 성공, `No issues found!`
- [앱] `flutter test`: 성공, `All tests passed!`
- [앱] `flutter run -d emulator-5554 --no-resident`: 성공, debug APK 설치 및 실행 확인
- [검증] `docs/screenshots`에 7개 핵심 화면 캡처 저장: 시작, 집중 중, 집중 완료, 퍼즐 해체, 퍼즐 완료, 휴식 중, 휴식 완료
- [아트] 512px Play 아이콘 후보와 Android mipmap 아이콘 크기/알파 확인: 성공
- [앱] `flutter analyze`: 성공, `No issues found!`
- [앱] `flutter test`: 성공, `All tests passed!`
- [앱] `flutter build apk --debug`: 성공, `build/app/outputs/flutter-apk/app-debug.apk` 생성
- [아트] `assets/icons/*.png` 16개 크기/알파 확인: 각 256 x 256 RGBA PNG
- [앱] `dart format lib test`: 성공, `Formatted 15 files (0 changed)`
- [앱] `flutter analyze`: 성공, `No issues found!`
- [앱] `flutter test`: 성공, `All tests passed!`
- [앱] `flutter build apk --debug`: 성공, `build/app/outputs/flutter-apk/app-debug.apk` 생성
- [앱] `flutter run -d emulator-5554 --no-resident`: 성공, debug APK 설치 및 실행 확인
- [검증] 앱 내부 이미지 아이콘이 반영된 7개 핵심 화면 캡처를 `docs/screenshots`에 갱신
- [아트] `assets/icons/*.png` 16개 투명 배경 확인: 각 256 x 256 PNG, alpha 포함, 네 모서리 alpha 0
- [앱] `flutter analyze`: 성공, `No issues found!`
- [앱] `flutter test`: 성공, `All tests passed!`
- [출시] `flutter build appbundle --release`: 성공, repo 밖 signing properties 사용, `build/app/outputs/bundle/release/app-release.aab` 생성
- [출시] `jarsigner -verify -certs build/app/outputs/bundle/release/app-release.aab`: 성공, `jar verified`
- [앱] `flutter devices`: 성공, Android 에뮬레이터 `emulator-5554` 감지
- [앱] `flutter run -d emulator-5554 --no-resident`: 성공, debug APK 설치 및 실행 확인
- [출시] 최종 upload key용 `flutter build appbundle --release`: 성공, `build/app/outputs/bundle/release/app-release.aab` 생성
- [출시] 최종 upload key용 `jarsigner -verify -certs build/app/outputs/bundle/release/app-release.aab`: 성공, `jar verified`
- [출시] AAB signer SHA-256이 upload keystore certificate 지문과 일치함을 확인
- [앱] `dart format lib test`: 성공, `Formatted 15 files (0 changed)`
- [앱] `flutter analyze`: 성공, `No issues found!`
- [앱] `flutter test`: 성공, `All tests passed!`
- [출시] 테스트 버튼 제거 후 `flutter build appbundle --release`: 성공, `build/app/outputs/bundle/release/app-release.aab` 생성
- [출시] 테스트 버튼 제거 후 `jarsigner -verify -certs build/app/outputs/bundle/release/app-release.aab`: 성공, `jar verified`
- [아트] feature graphic 크기/alpha 확인: 1024 x 500 JPG, alpha 없음
- [출시] `docs/screenshots/*.png` 7개 크기/alpha 확인: 각 1080 x 1920 PNG, alpha 없음
- [출시] 앱 이름, 짧은 설명, 릴리스 노트 길이와 정책 위험 문구를 확인했다.

### 할 일

- [출시] repo 밖 upload key와 비밀번호를 git 밖 백업에 보관한다.
- [출시] 프로덕션 검토 전 스토어 등록정보 이미지/설명과 앱 콘텐츠 정책 항목을 완료한다.

## 2026-05-29

### 시간순 요약

- [환경] Flutter, Dart, Android command-line tools, `adb`를 준비했고 `flutter doctor -v`가 실행되는 상태를 확인했다.
- [환경] Android SDK 경로와 licenses를 정리했고, zsh `compinit` 경고를 해결했다.
- [프로젝트] 현재 폴더를 Git repo root이자 Flutter project root로 정하고 초기 문서를 먼저 커밋했다.
- [앱] Android 전용 Flutter 프로젝트를 생성했고, 첫 화면은 `Focus Bomb` 제목만 표시하도록 정리했다.
- [문서] `README.md`에 현재 상태, 실행 방법, 검증 명령을 추가했다.
- [에뮬레이터] Android 16/API 36 AVD `focusbomb_api_36`을 만들고 APK 설치 및 실행을 확인했다.
- [아트] `docs/product_brief.md` 기준으로 5개 아트 콘셉트와 대표 이미지를 만들었다.
- [문서] `docs/art/README.md`에 아트 시안 목록, 추천 방향, 빠른 판정을 정리했다.
- [문서] MVP 기준을 `docs/prd.md`로 분리하고, Slice 실행 관리는 `docs/mvp-tasks.md`로 추적하기로 정했다.
- [문서] PRD 리뷰 후 `provider` 도입 시점, 해체 미션 진입 버튼, 서명된 AAB 기준을 명확히 했다.
- [앱] Slice 1로 25분 집중 시작, 1분 테스트 시작, 중단, 집중 완료 화면을 구현했다.
- [검증] Slice 1 위젯 테스트, 정적 분석, debug APK 빌드를 통과했다.
- [앱] Slice 2로 집중 완료 후 해체 미션 진입, 3단계 패널 탭, 오답 초기화, 해체 성공 화면을 구현했다.
- [검증] Slice 2 위젯 테스트, 정적 분석, Android 에뮬레이터 실행을 통과했다.
- [앱] Slice 3으로 해체 성공 시 날짜 기준 오늘 카운트 저장, 5분 휴식, 휴식 완료 후 다음 집중 흐름을 구현했다.
- [검증] Slice 3 위젯 테스트, 정적 분석, Android 에뮬레이터 실행을 통과했다.

### 결정

- 첫 버전은 Unity, Flame, Godot 없이 순수 Flutter Android 앱으로 진행한다.
- Flutter 프로젝트명은 `focusbomb`으로 둔다.
- Android package/application id는 `io.github.karais89.focusbomb`로 둔다.
- Android 앱 표시 이름은 `Focus Bomb`으로 둔다.
- 첫 화면은 기능 없이 `Focus Bomb` 제목만 표시한다.
- 아트 기본 방향은 `01-calm-desk-defuse`로 둔다.
- 해체 미션 화면은 `02-retro-control-room`의 조작 패널 감각을 참고한다.
- 실제 폭발물처럼 보이는 표현은 피하고, 토이 오브젝트, 퍼즐 패널, 앱 UI 오브젝트처럼 보이게 한다.
- MVP 실행은 Slice 단위로 진행하고, 체크박스는 검증 후에만 완료 처리한다.
- 가능한 경우 TDD 우선으로 진행하고, Slice 완료마다 검증 후 커밋한다.

### 검증 결과

- [환경] `flutter --version`: Flutter `3.44.0`
- [환경] `dart --version`: Dart `3.12.0`
- [환경] `flutter doctor -v`: Android toolchain 정상, Android SDK `36.0.0`, licenses accepted
- [앱] `dart format lib test`: 성공
- [앱] `flutter analyze`: 성공, `No issues found!`
- [앱] `flutter test`: 성공, `All tests passed!`
- [앱] `flutter build apk`: 성공, release APK 생성
- [에뮬레이터] `flutter install -d emulator-5554`: 성공
- [에뮬레이터] 앱 실행: `Focus Bomb` 제목 화면 표시 확인
- [아트] 생성 이미지 5개: `941 x 1672` PNG 확인 및 육안 검토 완료
- [문서] `docs/art` 안에서 민감정보와 로컬 절대 경로 패턴 문제를 발견하지 않았다.
- [문서] Slice 0 문서 작업은 `flutter analyze`, `flutter test`, 민감정보/로컬 경로 확인을 통과했다.
- [검증] Android 에뮬레이터가 연결되어 있지 않아 Slice 0에서는 `flutter run` 화면 확인을 생략했다.
- [앱] `dart format lib test`: 성공
- [앱] `flutter analyze`: 성공, `No issues found!`
- [앱] `flutter test`: 성공, `All tests passed!`
- [앱] `flutter build apk --debug`: 성공, debug APK 생성
- [앱] `flutter run -d emulator-5554 --no-resident`: 성공
- [검증] ADB 스크린샷으로 Slice 1 시작 화면과 집중 중 화면 출력을 확인했다.
- [앱] `flutter analyze`: 성공, `No issues found!`
- [앱] `flutter test`: 성공, `All tests passed!`
- [앱] `flutter run -d emulator-5554 --no-resident`: 성공, debug APK 설치 및 실행 확인
- [앱] `flutter analyze`: 성공, `No issues found!`
- [앱] `flutter test`: 성공, `All tests passed!`
- [앱] `flutter run -d emulator-5554 --no-resident`: 성공, debug APK 설치 및 실행 확인
- [앱] Android 실행 중 `shared_preferences_android`의 향후 Kotlin Gradle Plugin 호환성 경고가 출력됐으나 현재 빌드와 실행은 성공했다.

### 할 일

- [UI] Slice 4로 기능이 동작하는 MVP 화면의 비주얼과 문구를 정리한다.
