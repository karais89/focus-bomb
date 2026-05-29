# 개발 로그

## 2026-05-29

### 목표

S01 Focus Bomb 프로젝트 시작 전, Flutter/Android 개발 환경을 준비하고 `flutter doctor -v`가 실제로 실행되는 상태까지 확인한다.

### 결정

- 첫 버전은 Unity, Flame, Godot 없이 순수 Flutter Android 앱으로 진행한다.
- 로컬 폴더명은 `S01-focus-bomb`, 공개 저장소 이름은 나중에 `focus-bomb`으로 둔다.
- Android package/application id 후보는 `io.github.karais89.focusbomb`로 정한다.
- 이번 단계 범위는 Flutter 프로젝트 생성이 아니라 Flutter, Dart, Android SDK, `adb` 준비와 검증이다.

### 진행

- 현재 폴더와 도구 상태를 확인했다.
- Homebrew로 Flutter SDK와 Android command-line tools를 설치했다.
- Flutter cask 설치 후 내부 Dart 실행 파일 일부가 누락되어, Homebrew 캐시 zip에서 `dart`와 `dartvm`을 원래 위치로 복원했다.
- Android SDK 경로를 Flutter에 등록했다.
- Android SDK licenses를 사용자가 직접 수락한 뒤 Android SDK 패키지 설치가 완료된 상태를 검증했다.
- `~/.zshrc`에 Android SDK/`adb` PATH 설정이 들어간 것을 확인했다.
- zsh `compinit: insecure directories` 경고 원인을 확인하고 `/opt/homebrew/share`의 group-write 권한을 제거해 해결했다.

### 실행한 주요 명령

```bash
command -v flutter
command -v dart
command -v adb
command -v sdkmanager
printenv ANDROID_HOME
java -version

brew install --cask flutter android-commandlinetools

flutter config --android-sdk /opt/homebrew/share/android-commandlinetools
flutter --version
dart --version
sdkmanager --version
flutter doctor -v

/opt/homebrew/share/android-commandlinetools/platform-tools/adb version
PATH="/opt/homebrew/share/android-commandlinetools/platform-tools:$PATH" adb version

zsh -f -c 'autoload -Uz compaudit; compaudit'
chmod g-w /opt/homebrew/share
```

### 검증 결과

- `flutter --version`: 성공, Flutter `3.44.0`
- `dart --version`: 성공, Dart `3.12.0`
- `sdkmanager --version`: 성공, `20.0`
- `adb version`: 성공, Android Debug Bridge `37.0.0-14910828`
- `flutter doctor -v`: 성공적으로 실행됨
- Android toolchain: 정상, Android SDK `36.0.0`
- Android SDK path: `/opt/homebrew/share/android-commandlinetools`
- Android licenses: accepted
- 남은 doctor 이슈: Xcode/CocoaPods 경고 1개. 현재 목표가 Android-only이므로 이번 단계에서는 제외한다.

### 현재 상태

Flutter와 Android SDK는 Android 앱 개발을 시작할 수 있는 상태다. 기본 터미널에서 `adb`를 바로 쓰려면 새 터미널을 열거나 `source ~/.zshrc`를 실행하면 된다.

### Flutter 프로젝트 생성

현재 폴더를 Git repo root이자 Flutter project root로 사용하기로 했다. 먼저 기존 문서 상태를 첫 커밋으로 남긴 뒤, Flutter Android 프로젝트를 생성했다.

### 결정

- Flutter 프로젝트명은 `focusbomb`으로 둔다.
- Android package/application id는 `io.github.karais89.focusbomb`로 둔다.
- Android 앱 표시 이름은 `Focus Bomb`으로 둔다.
- 첫 화면은 기능 없이 `Focus Bomb` 제목만 표시한다.

### 진행

- `git init`으로 현재 폴더를 Git repo로 초기화했다.
- 기존 `AGENTS.md`, `README.md`, `docs/dev-log.md`, `docs/product_brief.md`를 `Add initial project notes` 커밋으로 먼저 저장했다.
- `flutter create --platforms=android --org io.github.karais89 --project-name focusbomb .`로 Android 전용 Flutter 프로젝트를 생성했다.
- `lib/main.dart`에서 Flutter counter template을 제거하고 제목 화면만 남겼다.
- `test/widget_test.dart`를 `Focus Bomb` 제목 표시 검증으로 변경했다.
- `android/app/src/main/AndroidManifest.xml`의 앱 표시 이름을 `Focus Bomb`으로 변경했다.
- `README.md`에 현재 상태, 실행 방법, 검증 명령을 추가했다.

### 검증 결과

- `dart format lib test`: 성공
- `flutter analyze`: 성공, `No issues found!`
- `flutter test`: 성공, `All tests passed!`
- `flutter build apk`: 성공, `build/app/outputs/flutter-apk/app-release.apk` 생성
- 첫 APK 빌드 과정에서 Android SDK에 NDK `28.2.13676358`와 CMake `3.22.1`이 추가 설치됐다.

### 현재 상태

Flutter Android 프로젝트가 루트에 생성되어 있고, 앱은 실행 시 `Focus Bomb` 제목만 표시한다. Android application id는 `io.github.karais89.focusbomb`로 설정되어 있다.

### 다음 작업

MVP 첫 기능으로 25분 집중 타이머와 테스트용 1분 타이머 중 하나를 작게 구현한다.
