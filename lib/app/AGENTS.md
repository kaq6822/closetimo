# AGENTS.md — lib/app (앱 셸)

라우팅과 테마(디자인 토큰)를 담당하는 앱 셸 레이어다.
프로젝트 공통 규칙(언어·테스트·빌드 검증)은 루트 [AGENTS.md](../../AGENTS.md)를 따른다.

## 구조

```text
app/
├── router.dart        # go_router 라우트 정의
├── app_locale.dart    # 007 기기 언어 → 앱 언어 결정
├── reminder_sync.dart # 006 데이터·설정 변경 시 알림 재예약, 누른 알림의 탭 이동
├── vision_refresher.dart # 005 앱으로 돌아올 때 기기 내 AI 상태 재확인
└── theme/
    ├── tokens.dart    # 디자인 토큰 (색상·간격·라운딩) — "The Digital Atelier"
    ├── typography.dart# 타이포 토큰 (TextTheme)
    ├── press_feedback.dart # 누름 반응(design.md §8)
    └── app_theme.dart # ThemeData 조립
```

## 이 레이어의 규칙

- **라우트 변경은 반드시 [contracts/routes.md](../../specs/001-home-dashboard/contracts/routes.md)와 동기화한다.**
  계약에 없는 라우트를 임의로 추가하지 않는다. 계약 변경이 먼저다.
- push 방식 진입 화면(itemDetail, addItem 등)은 `pushNamed`로 호출한다. `goNamed`와 혼용하지 말 것.
- **디자인 토큰의 단일 진실 원천**: 색상·간격·라운딩·타이포 값은 이 디렉토리의 `theme/`에서만 정의한다.
  다른 레이어에서 필요한 값이 없으면 여기에 토큰을 추가한 뒤 사용한다.
- 토큰 정의는 `.specify/memory/design.md`("The Digital Atelier")를 근거로 한다. 임의 값 추가 금지.
- 토큰 변경 후 `dart run tool/check_design_tokens.dart`로 하드코딩 위반이 없는지 확인한다.
- 이 레이어는 `features/`를 import할 수 있다(라우트 → 화면 연결). 반대 방향은 라우트 이름 상수로만 참조한다.
- **탭 스크롤**: 탭 화면은 셸이 물려준 `PrimaryScrollController`를 쓴다(현재 탭 다시 누르기·iOS 상태바 탭으로 맨 위 이동).
  탭 화면의 세로 스크롤에 별도 controller를 붙이지 않는다.
- **터치 영역 토큰(#49)**: 탭 가능한 컨트롤의 최소 터치 크기는 `ClosetimoSize.minTouchTarget`(48dp)이다.
  체크 윤곽선·선택 테두리 두께는 `ClosetimoSize.controlOutline`. 컨트롤 치수에 새 숫자가 필요하면
  `ClosetimoSize`에 토큰을 추가한다.
