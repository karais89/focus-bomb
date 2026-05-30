# Focus Bomb Art Concepts

이 폴더는 `docs/product_brief.md`를 기준으로 만든 이미지 생성용 프롬프트 시안이다.

## 브리프 반영 기준

- 핵심 감정: 25분 집중 뒤 짧은 해체 미션으로 얻는 완료감
- 화면 범위: 시작, 집중, 해체, 휴식, 성공 상태
- MVP 제약: 복잡한 애니메이션, 이펙트, 상점, 업그레이드 없음
- 안전한 표현: 실제 폭발물 묘사가 아니라 장난감, 게임 UI, 퍼즐 장치처럼 보이게 처리

## 시안 목록

1. `01-calm-desk-defuse.txt`
   - 가장 무난한 1순위 후보. 포커스 앱의 차분함과 게임화 요소를 같이 살린다.
2. `02-retro-control-room.txt`
   - 게임 느낌이 강한 후보. 해체 미션의 손맛을 강조하기 좋다.
3. `03-paper-cutout-puzzle.txt`
   - 제작 비용이 낮아 보이는 후보. 단순한 Flutter UI와 잘 맞는다.
4. `04-bright-neon-panel.txt`
   - 스토어에서 눈에 띄는 후보. 다만 과하면 MVP보다 무거워 보일 수 있다.
5. `05-friendly-bomb-squad.txt`
   - 캐릭터성이 있는 후보. 너무 유아적으로 보이지 않게 조절이 필요하다.

## 추천

초기 MVP에는 `01-calm-desk-defuse.txt`를 기본 방향으로 잡고, 해체 화면만 `02-retro-control-room.txt`의 조작 패널 감각을 섞는 것이 가장 안전하다.

이미지 모델에 넣을 때는 각 파일의 `Prompt` 블록을 그대로 사용하고, 앱 안에 들어가는 이미지는 텍스트 없는 버전으로 먼저 생성한다.

Slice 6 실행 전 아이콘, 앱 내 이미지, Google Play 제출용 이미지 기준은 `slice-6-image-prompt-research.md`를 참고한다.

## 생성 이미지

아래 이미지는 각 콘셉트의 모바일 세로형 대표 시안이다.

| 파일 | 빠른 판정 |
| --- | --- |
| `generated/01-calm-desk-defuse.png` | 1순위. 포커스 앱 분위기와 게임 오브젝트가 가장 안정적으로 섞인다. |
| `generated/02-retro-control-room.png` | 해체 미션 화면 참고용으로 좋다. 메인 톤으로 쓰면 게임성이 강해진다. |
| `generated/03-paper-cutout-puzzle.png` | 가볍고 구현 친화적이다. 다만 폭탄 해체보다는 퍼즐 카드 앱처럼 보인다. |
| `generated/04-bright-neon-panel.png` | 실제 폭발물 연상이 가장 적다. 대신 Focus Bomb 고유성이 약해질 수 있다. |
| `generated/05-friendly-bomb-squad.png` | 캐릭터성은 좋지만 검은 구형 장치가 폭탄 이미지를 조금 더 떠올리게 한다. 보조 후보로 둔다. |
| `generated/focus-bomb-icon-source.png` | Slice 6 선택 원본. 토마토형 집중 타이머와 체크 모양 토이 퍼즐 요소가 작게도 읽힌다. |
| `generated/focus-bomb-play-icon-512.png` | Slice 6 제출용 512px 아이콘 후보. Android 런처 아이콘 리사이즈 원본으로도 사용했다. |
| `generated/focus-bomb-feature-graphic-1024x500.jpg` | Slice 8 Play Store feature graphic 후보. 텍스트 없이 토마토형 집중 타이머와 토이 퍼즐 완료감을 보여준다. |
| `generated/in-app-icons/icon-sheet-source.png` | Slice 6 보정 원본. 앱 내부에서 쓸 16개 아이콘을 4x4 시트로 생성했다. |
| `generated/in-app-icons/icon-sheet-chroma-source.png` | 투명 배경 보정용 chroma-key 원본. |
| `generated/in-app-icons/icon-sheet-transparent.png` | chroma-key 배경을 alpha로 제거한 16개 인앱 아이콘 시트. |

## Slice 6 선택 결과

선택 이미지: `generated/focus-bomb-icon-source.png`

적용 위치:

- `generated/focus-bomb-play-icon-512.png`: Google Play listing icon 후보
- `android/app/src/main/res/mipmap-*/ic_launcher.png`: Android 런처 아이콘

선택 이유:

- `01-calm-desk-defuse` 방향의 차분한 생산성 앱 톤을 유지한다.
- 토마토형 타이머, 시계 다이얼, 체크 모양 연결선으로 `집중 타이머 + 완료 퍼즐`이 읽힌다.
- 텍스트, 숫자, 배지, 워터마크가 없어 앱/스토어 아이콘 후보로 쓰기 쉽다.
- 실제 폭발물, 화재, 연기, 무기, 군사 장비 표현이 없다.

## Slice 6 보정 결과

처음 Slice 6 적용은 런처/스토어 아이콘에만 치우쳤다. 보정 작업에서는 `assets/icons` 아래 16개 인앱 아이콘을 추가하고, 화면 헤더, 버튼, 퍼즐 패널, 오늘 완료 카운트에 실제로 연결했다.

추가 보정에서는 인앱 아이콘 배경을 단색 chroma-key 제거 방식으로 투명 PNG로 교체했다. 앱이 실제로 참조하는 `assets/icons` 파일과 문서 보관용 `generated/in-app-icons` 개별 PNG를 같은 투명 자산으로 맞췄다.

프롬프트와 파일 매핑은 `slice-6-in-app-icon-prompts.md`에 따로 기록한다.

앞으로는 `앱 아이콘`과 `앱 내부 아이콘`을 분리해서 기록한다. 전자는 런처/스토어 자산이고, 후자는 Flutter 화면 안에서 실제 렌더링되는 이미지 asset이다.

## Slice 8 Play Store 이미지

- `generated/focus-bomb-play-icon-512.png`: 512 x 512 앱 아이콘 후보
- `generated/focus-bomb-feature-graphic-1024x500.jpg`: 1024 x 500 feature graphic 후보, alpha 없음
- `docs/screenshots/*.png`: 실제 Android 에뮬레이터에서 캡처한 7개 핵심 화면, 각 1080 x 1920 PNG, alpha 없음
