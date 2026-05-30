# Google Play Store Metadata Draft

이 문서는 Focus Bomb 내부 테스트 제출에 필요한 기본 스토어 메타 초안이다.
최종 입력 전 Play Console의 현재 필수 항목과 앱 권한 정보를 다시 확인한다.

## App Info

- App name: Focus Bomb
- Package name: `io.github.karais89.focusbomb`
- Version: `1.0.0+1`
- Category: Productivity
- Price: Free
- Ads: No
- In-app purchases: No

## Short Description

25분 집중 뒤 짧은 퍼즐 해체로 완료감을 주는 포커스 타이머

## Full Description

Focus Bomb은 25분 집중 세션을 시작하고, 끝나면 짧은 토이 퍼즐 해체 미션으로 완료감을 주는 포커스 타이머입니다.

집중을 마치면 정해진 순서대로 3개의 토이 패널을 탭합니다. 퍼즐을 완료하면 오늘 완료 횟수가 증가하고 5분 휴식으로 이어집니다.

복잡한 계정, 통계, 광고, 결제 없이 바로 시작할 수 있는 작은 집중 루프를 목표로 합니다.

## Release Notes

```text
<ko-KR>
Focus Bomb 첫 내부 테스트 버전입니다.
- 25분 집중 타이머
- 3단계 토이 패널 퍼즐
- 오늘 완료 횟수 저장
- 5분 휴식 타이머
</ko-KR>
```

## Screenshots

내부 테스트 제출용 핵심 화면 캡처는 `docs/screenshots`에 둔다.
각 파일은 1080 x 1920 PNG이며 alpha를 포함하지 않는다.

- `docs/screenshots/01-start.png`: 시작 화면
- `docs/screenshots/02-focus.png`: 집중 중
- `docs/screenshots/03-focus-complete.png`: 집중 완료
- `docs/screenshots/04-defuse-puzzle.png`: 퍼즐 해체
- `docs/screenshots/05-puzzle-complete.png`: 퍼즐 완료
- `docs/screenshots/06-rest.png`: 휴식 중
- `docs/screenshots/07-rest-complete.png`: 휴식 완료

## Graphic Assets

- App icon candidate: `docs/art/generated/focus-bomb-play-icon-512.png`
- Feature graphic candidate: `docs/art/generated/focus-bomb-feature-graphic-1024x500.jpg`
- Android launcher icons: `android/app/src/main/res/mipmap-*/ic_launcher.png`

## Data Safety Draft

- Account creation: No
- Network feature: No
- Personal data collection: No
- Ads SDK: No
- Payment feature: No
- Local storage: Today's completion count is saved on the device with `shared_preferences`.

Play Console 입력 전 실제 Android permissions, SDK 목록, 데이터 보안 설문 항목과 대조한다.

## Store Text Check

- App name: 30자 제한 안에 들어간다.
- Short description: 80자 제한 안에 들어간다.
- Store text: 순위, 가격, 할인, 설치 유도, 과도한 키워드, 사용자 후기 문구를 넣지 않았다.
- Release notes: 프로모션 목적이나 사용자의 특정 행동 유도 없이 이번 내부 테스트 버전의 기능만 적었다.
- Release notes language tag: `<ko-KR>` 형식을 사용했다.

## Internal Test Notes

- Play Console 내부 테스트 트랙 업로드는 완료했고 최신 출시 버전은 `1.0.0+1`이다.
- release signing key, password, service account, Play Console 계정 정보는 repo에 저장하지 않는다.
- `1분 테스트 시작`과 `1분 휴식 테스트`는 내부 테스트 제출용 UI에서 숨긴다.

## Self Review

필수 수정 없음. 남은 리스크는 Play Console의 실제 입력 항목이 바뀔 수 있고, 최종 업로드 전 계정별 필수 정책 문항을 다시 확인해야 한다는 점이다. 개인정보 처리방침 URL, 타깃 연령, 연락처처럼 사용자가 확정해야 하는 항목은 이 문서에서 대신 확정하지 않았다.
