# Slice 6 In-App Icon Prompts

작성일: 2026-05-30

## 작업 계약

목표: Focus Bomb 앱 화면 안에서 실제로 사용하는 이미지 아이콘 세트를 만든다.

범위:

- 현재 앱 화면과 버튼에 대응하는 16개 인앱 아이콘 생성
- 생성 원본 시트와 개별 PNG 보관
- 투명 배경 보정용 chroma-key 원본과 투명 PNG 시트 보관
- Flutter asset으로 등록해 실제 화면에서 렌더링
- 런처/스토어 아이콘과 앱 내부 아이콘 용도 분리 기록

제외:

- 새 기능 추가
- 복잡한 애니메이션
- 실제 폭발물처럼 보이는 표현
- 텍스트, 숫자, 앱 이름, 배지, 워터마크

성공 기준:

- `assets/icons/*.png` 16개가 앱 asset으로 등록되어 있다.
- 개별 인앱 아이콘은 투명 배경을 가진 256 x 256 PNG다.
- 시작, 집중, 완료, 퍼즐, 휴식 화면에서 Material icon 대신 이미지 아이콘이 보인다.
- 퍼즐 패널 버튼도 이미지 아이콘을 사용한다.
- 프롬프트와 파일 매핑이 문서에 남아 있다.

## 생성 프롬프트

```text
Use case: logo-brand
Asset type: in-app icon sprite sheet for a Flutter focus timer app
Primary request: Create one square 4 by 4 grid sprite sheet containing 16 separate small app icons, each centered in its own equal square cell with generous padding.
Style: polished friendly 3D clay-like mobile UI icons, clean readable silhouettes, consistent lighting, no shadows crossing cell boundaries.
Palette: warm off-white cell background #FFFBF2, graphite #24342E, deep sage green #2F6F5E, muted amber #D9953D, tomato red accents only where useful.
Icon order, left to right, top to bottom: 1 rounded focus timer, 2 active focus hourglass, 3 focus complete check badge, 4 harmless toy defuse puzzle panel, 5 puzzle success shield with check, 6 rest mug with leaf, 7 rest complete flag, 8 start play triangle button, 9 stop square button, 10 test speed gauge, 11 toy toggle module, 12 toy plug connector module, 13 toy dial module, 14 today progress tokens, 15 next focus arrow, 16 calm app mark.
Constraints: no text, no numbers, no labels, no app name, no logo wordmark, no watermark, no realistic explosive parts, no detonator, no fire, no smoke, no sparks, no weapon, no military cues. The toy defuse elements must look like harmless rounded puzzle UI modules, not a real device.
```

## 투명 배경 보정 프롬프트

```text
Use case: logo-brand
Asset type: transparent-ready in-app icon sprite sheet for a Flutter focus timer app
Primary request: Create one square 4 by 4 grid sprite sheet containing 16 separate small app icons, each centered in its own equal square cell with generous padding.
Background requirement: The entire background behind and between every icon must be perfectly flat solid #00ff00 chroma-key green for background removal. No shadows, gradients, textures, reflections, borders, cell backgrounds, panels, rounded cards, or lighting variation on the green background. Do not use #00ff00 anywhere in the icons themselves.
Style: polished friendly 3D clay-like mobile UI icons, clean readable silhouettes, consistent lighting, crisp edges, no cast shadows and no contact shadows.
Palette for icons only: graphite #24342E, deep sage green #2F6F5E, muted amber #D9953D, tomato red accents only where useful, warm cream only inside the icon objects.
Icon order, left to right, top to bottom: 1 rounded focus timer, 2 active focus hourglass, 3 focus complete check badge, 4 harmless toy defuse puzzle panel, 5 puzzle success shield with check, 6 rest mug with leaf, 7 rest complete flag, 8 start play triangle button, 9 stop square button, 10 test speed gauge, 11 toy toggle module, 12 toy plug connector module, 13 toy dial module, 14 today progress tokens, 15 next focus arrow, 16 calm app mark.
Constraints: no text, no numbers, no labels, no app name, no logo wordmark, no watermark, no realistic explosive parts, no detonator, no fire, no smoke, no sparks, no weapon, no military cues. The toy defuse elements must look like harmless rounded puzzle UI modules, not a real device.
```

투명 배경 요청은 이미지 생성 단계에서 직접 alpha PNG가 보장되지 않을 수 있으므로, 단색 `#00ff00` chroma-key 원본을 만든 뒤 로컬 후처리로 배경을 alpha로 제거했다.

## 파일 매핑

원본 시트:

- `generated/in-app-icons/icon-sheet-source.png`
- `generated/in-app-icons/icon-sheet-chroma-source.png`
- `generated/in-app-icons/icon-sheet-transparent.png`

앱 적용 파일:

| 앱 에셋 | 용도 |
| --- | --- |
| `assets/icons/focus_timer.png` | 시작 화면 헤더 |
| `assets/icons/focus_active.png` | 집중 중 화면 헤더 |
| `assets/icons/focus_complete.png` | 집중 완료 화면 헤더 |
| `assets/icons/defuse_panel.png` | 퍼즐 시작 버튼, 퍼즐 해체 화면 헤더 |
| `assets/icons/defuse_success.png` | 퍼즐 완료 화면 헤더 |
| `assets/icons/rest_mug.png` | 휴식 시작 버튼 |
| `assets/icons/rest_complete.png` | 휴식 완료 화면 헤더 |
| `assets/icons/start_play.png` | 25분 집중 시작 버튼 |
| `assets/icons/stop_button.png` | 중단 버튼 |
| `assets/icons/test_speed.png` | 1분 테스트 버튼 |
| `assets/icons/panel_toggle.png` | 토이 패널 1 버튼 |
| `assets/icons/panel_plug.png` | 토이 패널 2 버튼 |
| `assets/icons/panel_dial.png` | 토이 패널 3 버튼 |
| `assets/icons/today_progress.png` | 오늘 완료 카운트 보조 아이콘 |
| `assets/icons/next_focus.png` | 다음 집중 시작 버튼 |
| `assets/icons/calm_mark.png` | 휴식 중 화면 헤더 |

## 재발 방지

앞으로 이미지 적용 Slice에서는 아래 두 항목을 별도 체크박스로 분리한다.

- 런처/스토어 아이콘: Android launcher icon, Google Play listing icon, feature graphic
- 앱 내부 아이콘: Flutter 화면 헤더, 버튼, 상태 표시, 퍼즐 패널에 실제로 렌더링되는 이미지 asset

`앱 아이콘`이라는 표현만 있으면 launcher icon인지 in-app icon인지 먼저 분리해서 확인한다. 둘 다 필요한 경우 `또는`이 아니라 각각 완료 조건을 둔다.

## 자체 리뷰 결과

필수 수정 없음. 남은 리스크는 4x4 시트에서 잘라낸 아이콘이라 확대 시 개별 아이콘별 가장자리 세부 보정 여지가 있다는 점이다. MVP 화면 크기 기준에서는 alpha와 투명 모서리 검증을 통과했다.
