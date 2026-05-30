# Internal Test Readiness

Date: 2026-05-30

## Status

Focus Bomb은 Google Play 내부 테스트 제출 전 로컬 준비 검증을 통과했다.
실제 Play Console 업로드는 이 repo 범위에서 제외한다.

## Build Target

- App name: Focus Bomb
- Package name: `io.github.karais89.focusbomb`
- Version: `1.0.0+1`
- AAB output: `build/app/outputs/bundle/release/app-release.aab`

## Prepared Materials

- README current-state summary and release build command
- Store metadata draft: `docs/play-store-metadata.md`
- Core screenshots: `docs/screenshots/01-start.png` through `docs/screenshots/07-rest-complete.png`
- 512px app icon candidate: `docs/art/generated/focus-bomb-play-icon-512.png`
- Android launcher icons: `android/app/src/main/res/mipmap-*/ic_launcher.png`

## Release Signing

Release signing uses the `FOCUSBOMB_KEY_PROPERTIES` environment variable.
The properties file and keystore must stay outside the repo.

Required properties:

```properties
storeFile=/path/outside/repo/upload-keystore.jks
storePassword=<store-password>
keyAlias=<key-alias>
keyPassword=<key-password>
```

Current verification used a repo-external temporary upload key only to prove the signing path.
Before Play Console upload, replace it with a stable upload key that is backed up outside the repo.

## Verification

- `flutter analyze`: passed, `No issues found!`
- `flutter test`: passed, `All tests passed!`
- `flutter build appbundle --release`: passed with repo-external signing properties
- `jarsigner -verify -certs build/app/outputs/bundle/release/app-release.aab`: passed, `jar verified`
- `flutter devices`: Android emulator `emulator-5554` detected
- `flutter run -d emulator-5554 --no-resident`: passed, debug APK installed and launched

## Known Warnings

- `shared_preferences_android` currently emits Flutter's future Kotlin Gradle Plugin compatibility warning during Android builds.
- The verification AAB is signed with a temporary self-signed key, so `jarsigner` reports self-signed certificate warnings. This is expected for local signing-path verification and must not be treated as the final Play upload key decision.

## Remaining Decisions

- Decide whether `1분 테스트 시작` and `1분 휴식 테스트` remain visible in the internal test build.
- Use a stable repo-external upload key before actual Play Console upload.

## Self Review

필수 수정 없음. 민감한 키, 비밀번호, 계정 정보, 실제 로컬 절대 경로는 repo 문서에 기록하지 않았다.
