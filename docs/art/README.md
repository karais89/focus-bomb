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
