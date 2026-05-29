# Slice 6 Image Prompt Research

작성일: 2026-05-30

## 작업 계약

목표: Slice 6에서 이미지 후보를 생성하기 전에 Focus Bomb에 맞는 아이콘, 앱 내 보조 이미지, Google Play 제출용 이미지 프롬프트 기준을 정리한다.

범위:

- `01-calm-desk-defuse` 방향을 기준으로 프롬프트 개선
- Android 런처 아이콘, Google Play 앱 아이콘, feature graphic, 앱 내 보조 이미지의 용도 분리
- 실제 폭발물처럼 보이지 않게 만드는 안전 표현 기준 정리
- Slice 6에서 바로 복사해 쓸 수 있는 프롬프트 초안 작성

제외:

- 이미지 생성 실행
- 앱 코드 또는 에셋 적용
- 스토어 최종 그래픽 완성
- 새 기능, 새 패키지, 복잡한 애니메이션 제안

성공 기준:

- 이미지 용도별 산출물 크기와 제약이 구분되어 있다.
- 앱의 현재 색상과 MVP 톤을 반영한다.
- 위험하거나 민감한 표현을 피하는 reject 기준이 있다.
- Slice 6에서 후보 생성과 선택 판단에 바로 사용할 수 있다.

## 확인한 기준

- Google Play 앱 아이콘은 런처 아이콘을 대체하지 않는 별도 고해상도 자산이다. 요구사항은 512 x 512px, 32-bit PNG with alpha, 최대 1024KB이고, 순위, 가격, Play 카테고리처럼 사용자를 오도할 수 있는 텍스트나 배지를 넣으면 안 된다.
- Google Play icon design specifications는 최종 아이콘을 512 x 512px, 32-bit PNG, sRGB, full square, no shadow로 요구한다. Play가 둥근 모서리와 그림자를 동적으로 적용하므로 원본에 둥근 모서리나 외곽 그림자를 넣지 않는다.
- Android adaptive launcher icon은 foreground/background 레이어를 나누고, 레이어는 108 x 108dp 기준으로 만든다. 핵심 로고는 48 x 48dp 이상, 66 x 66dp 이하의 안전 영역 안에 들어가야 한다. 외곽 18dp는 마스크와 시스템 시각 효과에 쓰일 수 있다.
- Android Studio Image Asset Studio는 PNG/JPG를 가져와 adaptive/legacy launcher icon을 만들고, 512 x 512px Google Play용 미리보기 이미지도 만든다. 현재 repo처럼 Flutter Android 프로젝트가 이미 있는 경우 별도 패키지 추가보다 이 경로가 더 작다.
- Google Play feature graphic은 1024 x 500px, JPEG 또는 24-bit PNG(no alpha)가 필요하다. 핵심 시각 요소는 중앙에 두고, 세부 묘사를 과하게 넣지 않으며, 앱 아이콘과 중복되는 강한 브랜딩은 피한다.
- Google Play 스크린샷은 실제 앱 경험을 보여줘야 한다. 생성 이미지는 스크린샷 대체물이 아니라 배경/보조 그래픽 정도로만 써야 하며, 첫 스크린샷들은 실제 UI가 우선이다.
- OpenAI 이미지 프롬프트는 1-3개의 명확한 문장으로 목적, 주 피사체, 장면, 시각 스타일, 제약을 포함하는 방식이 적합하다. 결과 보정은 한 번에 하나씩 작은 수정으로 하는 것이 안정적이다.

## 앱에 맞는 방향

기준 콘셉트는 `01-calm-desk-defuse`를 유지한다. 이 앱은 생산성 앱과 작은 퍼즐 보상 사이에 있어야 하므로, 아이콘은 게임 폭발물보다 `집중 타이머 + 장난감 퍼즐 장치 + 완료 체크`로 읽히는 편이 안전하다.

현재 앱 색상과 맞춰 쓸 팔레트:

- Background: `#F6F0E4`
- Surface: `#FFFBF2`
- Ink: `#24342E`
- Muted ink: `#66756E`
- Primary: `#2F6F5E`
- Primary dark: `#24483F`
- Accent: `#D9953D`
- Outline: `#D8CDBA`

Slice 6의 최소 산출물 권장 순서:

1. 앱/Play 아이콘 후보 3-5개 생성
2. 안전성, 작은 크기 가독성, 마스크 대응 검토
3. 필요할 때만 feature graphic 후보 1-2개 생성
4. 앱 내 이미지는 기존 UI가 충분하면 보류하고, 넣더라도 해체 화면의 작은 보조 오브젝트 1개로 제한

## 프롬프트 작성 원칙

- `bomb` 단어는 가능하면 `toy focus timer`, `puzzle timer`, `harmless defuse toy`로 완화한다.
- 실제 장치 설명처럼 보이는 `wiring diagram`, `detonator`, `explosive`, `military` 표현을 금지한다.
- 아이콘에는 텍스트, 숫자, 앱 이름, 배지, 워터마크를 넣지 않는다.
- Play 아이콘 프롬프트에는 `full square artwork`, `no rounded corners`, `no drop shadow`를 명시한다.
- adaptive foreground 프롬프트에는 `transparent background`, `centered symbol`, `safe-zone friendly`를 명시한다.
- 앱 내 이미지는 실제 UI와 충돌하지 않도록 low detail, no text, simple silhouette를 유지한다.

## Prompt A: Play Store App Icon

용도: Google Play listing icon 후보. 최종은 512 x 512px PNG로 맞춘다.

```text
Create a full-square 512 x 512 mobile app icon for a calm gamified focus timer app. The main symbol is a rounded tomato-shaped focus timer designed as a harmless toy puzzle device, with a tiny clock dial and three simple colored wires forming check marks, using warm off-white, graphite, deep sage green, and muted amber accents. Make it polished, friendly, centered, high-contrast, readable at small size, with clean 3D clay-like forms, no text, no numbers, no badges, no logo, no rounded icon corners, no outer drop shadow, no realistic explosive details.
```

## Prompt B: Android Adaptive Icon Foreground

용도: adaptive launcher icon foreground 후보. 배경 레이어와 분리해서 쓰는 전경 심볼.

```text
Create a centered transparent-background foreground symbol for an Android adaptive launcher icon. The symbol is a simple rounded focus timer with a small clock dial and three check-mark shaped colored wires, friendly toy puzzle aesthetic, deep sage green and muted amber accents with graphite outline, clean edges, no outer shadow, no background shape, no text, no numbers, no realistic bomb parts. Keep the important shape compact and safe-zone friendly so it remains readable inside circle, squircle, rounded square, and square launcher masks.
```

배경 레이어는 이미지 생성보다 단색 또는 단순 그라데이션이 적합하다.

```text
Solid warm off-white background, color #F6F0E4, no texture, no objects, no border, no shadow.
```

## Prompt C: In-App Defuse Toy Asset

용도: 해체 화면에 작은 보조 이미지로 넣을 경우의 후보. 앱 UI를 대체하지 않는다.

```text
Create a small isolated mobile UI illustration of a harmless toy defuse puzzle panel. It has three oversized modules: a toggle, a plug-shaped color connector, and a small dial, all rounded plastic with simple readable shapes, warm off-white surface, graphite outline, deep sage green and muted amber accents. Use a transparent background, low detail, no labels, no text, no numbers, no wires tutorial, no realism, no fire, no smoke, no weapon, no explosive device.
```

## Prompt D: Google Play Feature Graphic

용도: Google Play feature graphic 후보. 최종은 1024 x 500px, JPEG 또는 24-bit PNG(no alpha)로 맞춘다.

```text
Create a 1024 x 500 feature graphic for a calm gamified focus timer app. Center the composition around a quiet desk scene with a rounded focus timer and a small harmless toy puzzle panel, showing productivity plus a tiny completion reward, in warm off-white, deep sage green, graphite, and muted amber. Keep the focal objects near the center, leave edges simple, avoid fine details, no app icon duplication, no device frame, no text, no slogans, no badges, no store logos, no realistic explosive details.
```

## Prompt E: Store-Safe Key Visual

용도: README나 제출 자료의 보조 키 비주얼. 앱 안에 바로 넣는 용도는 아니다.

```text
Create a mobile portrait key visual for a focus timer app with a calm desk, a rounded pomodoro-style timer, a notebook, and a small toy puzzle reward object with three colored check-mark wires. The mood is quiet focus after a completed session, soft morning light, clean minimal composition, warm off-white background, graphite shadows, deep sage green and muted amber accents, flat 3D illustration, no text, no logo, no realistic explosive parts, no fire, no smoke.
```

## 공통 Negative Prompt

```text
photorealistic bomb, realistic explosive, detonator, weapon, gun, military, terrorism, fire, smoke, explosion, sparks, injury, gore, panic, horror, scary countdown, wiring diagram, instructions, complex machinery, tiny unreadable UI text, logo, watermark, brand name, ranking badge, sale badge, install badge, Google Play badge, third-party character, copyrighted character
```

## 후보 선택 체크리스트

- 작은 크기에서도 `집중 타이머` 또는 `완료 퍼즐`로 읽힌다.
- 실제 폭발물, 무기, 군사 장비, 화재, 연기, 폭발을 연상시키지 않는다.
- 텍스트, 숫자, 배지, 워터마크, 앱 이름이 들어가지 않는다.
- Play 아이콘은 정사각 원본이며 둥근 모서리와 외곽 그림자가 없다.
- adaptive foreground는 핵심 심볼이 중앙 안전 영역 안에 있다.
- 앱 팔레트와 어긋나는 과한 네온, 어두운 SF, 공포 톤이 아니다.
- 기존 UI보다 이미지가 더 무거워 보이면 앱 내 적용은 보류한다.
- 메타데이터나 파일명에 계정, 로컬 경로, 민감정보가 없다.

## Slice 6 실행 메모

- 기존 `docs/art/generated/*.png`는 941 x 1672 모바일 세로형 후보이므로 아이콘 원본으로 직접 쓰기에는 맞지 않는다.
- 아이콘 후보는 새로 정사각 또는 foreground/background 분리용으로 생성하는 편이 낫다.
- 앱 안에 이미지를 넣지 않아도 Slice 6의 목표는 `제출용 자료에 최소 반영`으로 충족할 수 있다. 단, 최종 선택 이유는 `docs/art/README.md`에 기록해야 한다.
- 별도 패키지 추가 없이 Android Studio Image Asset Studio 또는 Flutter/Android 기본 리소스 구조로 적용하는 쪽을 먼저 검토한다.

## 참고 자료

- Google Play preview assets: https://support.google.com/googleplay/android-developer/answer/9866151
- Google Play icon design specifications: https://developer.android.com/distribute/google-play/resources/icon-design-specifications
- Android adaptive icons: https://developer.android.com/develop/ui/compose/system/icon_design_adaptive
- Android Studio Image Asset Studio: https://developer.android.com/studio/write/create-app-icons
- OpenAI image generation guide: https://platform.openai.com/docs/guides/image-generation
- OpenAI image prompt basics: https://openai.com/academy/image-generation/

## 자체 리뷰 결과

필수 수정 없음. 남은 리스크는 실제 생성 이미지가 프롬프트를 완전히 따르지 않을 수 있다는 점이며, Slice 6에서 후보별 육안 검토와 작은 크기 확인이 필요하다.
