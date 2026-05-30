# Internal Test Readiness

Date: 2026-05-30

## Status

Focus Bomb은 Google Play 내부 테스트 트랙에 업로드되어 활성 상태가 되었다.
Play Console 계정 정보, 내부 테스트 링크, 계정 인증, 정책 입력 세부값은 repo에 기록하지 않는다.

## Build Target

- App name: Focus Bomb
- Package name: `io.github.karais89.focusbomb`
- Version: `1.0.0+1`
- AAB output: `build/app/outputs/bundle/release/app-release.aab`

## Prepared Materials

- README current-state summary and release build command
- Store metadata draft: `docs/play-store-metadata.md`
- Release notes draft: `docs/play-store-metadata.md`
- Core screenshots: `docs/screenshots/01-start.png` through `docs/screenshots/07-rest-complete.png` as 1080 x 1920 PNG files without alpha
- 512px app icon candidate: `docs/art/generated/focus-bomb-play-icon-512.png`
- 1024 x 500 feature graphic candidate: `docs/art/generated/focus-bomb-feature-graphic-1024x500.jpg`
- Android launcher icons: `android/app/src/main/res/mipmap-*/ic_launcher.png`
- Demo video: `docs/demo/focus-bomb-demo-20260530.mp4`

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

A stable repo-external upload key is now used for the Play Console upload build.
The keystore and password properties remain outside the repo and must be backed up outside git.

## Verification

- `flutter analyze`: passed, `No issues found!`
- `flutter test`: passed, `All tests passed!`
- `flutter build appbundle --release`: passed with repo-external signing properties
- `jarsigner -verify -certs build/app/outputs/bundle/release/app-release.aab`: passed, `jar verified`
- Upload certificate SHA-256 matched the generated upload keystore certificate.
- `flutter devices`: Android emulator `emulator-5554` detected
- `flutter run -d emulator-5554 --no-resident`: passed, debug APK installed and launched
- Play Store screenshot files: verified as 1080 x 1920 PNG files without alpha
- Feature graphic: verified as 1024 x 500 JPG without alpha
- Store text and release notes: reviewed for internal test input
- Play Console internal test track: active with latest release `1.0.0+1`
- Demo video: recorded from Android emulator using a short demo build

## Known Warnings

- `shared_preferences_android` currently emits Flutter's future Kotlin Gradle Plugin compatibility warning during Android builds.
- The verification AAB is signed with a self-signed upload key, so `jarsigner` reports self-signed certificate warnings. This is expected for an upload key.

## Remaining Work

- Back up the repo-external upload keystore and passwords outside git.
- Complete public store listing assets and app content policy forms before production review.
- Track external Play Console account verification separately from repo docs.

## Self Review

필수 수정 없음. 민감한 키, 비밀번호, 계정 정보, 실제 로컬 절대 경로는 repo 문서에 기록하지 않았다.
