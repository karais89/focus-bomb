# Focus Bomb

Focus Bomb은 25분 집중 세션이 끝나면 짧은 토이/퍼즐 해체 미션으로 완료감을 주는 게임화 포커스 타이머 앱입니다.

## 현재 상태

집중 타이머, 3단계 퍼즐 해체 미션, 날짜 기준 오늘 완료 카운트, 5분 휴식, 휴식 완료 후 다음 집중 흐름을 구현했습니다.

Google Play 내부 테스트 트랙에는 `1.0.0+1` AAB가 업로드되어 활성 상태입니다. 기본 스토어 메타 초안, 핵심 화면 캡처, 앱 아이콘, feature graphic, 짧은 시연 영상, repo 밖 파일 기반 release signing 설정을 준비했습니다.

## 핵심 아이디어

25분 동안 집중한 뒤, 짧은 퍼즐 해체 미션을 완료하면 오늘 완료 횟수가 증가합니다. 이후 5분 휴식으로 넘어가고, 다시 다음 집중 세션을 시작할 수 있습니다.

## 범위

자세한 MVP 범위와 제외 항목은 [제품 브리프](docs/product_brief.md)를 기준으로 합니다.

## 실행 방법

처음 받았거나 의존성이 바뀐 뒤에는 패키지를 준비합니다.

```bash
flutter pub get
```

연결된 Android 기기나 에뮬레이터를 확인합니다.

```bash
flutter devices
```

앱을 실행합니다.

```bash
flutter run
```

기기가 여러 개이면 대상 기기를 지정합니다.

```bash
flutter run -d <device-id>
```

## 검증

```bash
flutter analyze
flutter test
flutter build apk
```

내부 테스트 제출용 AAB는 repo 밖 signing properties 파일을 지정해 생성합니다.

```bash
export FOCUSBOMB_KEY_PROPERTIES=/path/outside/repo/focusbomb-key.properties
flutter build appbundle --release
```

`FOCUSBOMB_KEY_PROPERTIES`가 가리키는 파일은 repo 밖에 두고 아래 값을 포함합니다.

```properties
storeFile=/path/outside/repo/upload-keystore.jks
storePassword=<store-password>
keyAlias=<key-alias>
keyPassword=<key-password>
```

## 제출 준비 자료

- 스토어 메타 초안: [docs/play-store-metadata.md](docs/play-store-metadata.md)
- 제출 준비 상태: [docs/internal-test-readiness.md](docs/internal-test-readiness.md)
- 핵심 화면 캡처: [docs/screenshots](docs/screenshots)
- 짧은 시연 영상: [docs/demo/focus-bomb-demo-20260530.mp4](docs/demo/focus-bomb-demo-20260530.mp4)
- 512px 아이콘 후보: [docs/art/generated/focus-bomb-play-icon-512.png](docs/art/generated/focus-bomb-play-icon-512.png)
- Feature graphic 후보: [docs/art/generated/focus-bomb-feature-graphic-1024x500.jpg](docs/art/generated/focus-bomb-feature-graphic-1024x500.jpg)

프로덕션 검토 전에는 Play Console에서 공개 스토어 등록정보, 앱 콘텐츠 정책 항목, repo 밖 upload key 백업을 별도로 완료해야 합니다.
