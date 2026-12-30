# AGENTS.md — lib/core (공용 인프라)

특정 기능에 속하지 않는 공용 인프라 레이어다: 영속화 유틸, 순수 유틸, 재사용 위젯.
프로젝트 공통 규칙(언어·테스트·빌드 검증)은 루트 [AGENTS.md](../../AGENTS.md)를 따른다.

## 구조

```text
core/
├── notifications/
│   └── reminder_notifier.dart # 로컬 알림 예약·권한(플러그인은 이 파일에서만 쓴다) — 006
├── persistence/
│   └── image_store.dart    # 이미지 파일 sandbox 저장 (documents/items/)
├── utils/
│   ├── clock.dart          # 시간 추상화 (테스트에서 고정 시간 주입용)
│   └── date_formatter.dart # 언어별 날짜 포맷
├── vision/
│   ├── color_extractor.dart # 사진 대표 색상 추출(순수 Dart, 팔레트는 호출자가 준다) — 005
│   └── native_vision.dart   # 기기 내 사진 분석 채널 래퍼(closetimo/vision). iOS Swift·Android Kotlin(ML Kit) 구현
└── widgets/                # 디자인 시스템 공용 위젯 (bottom_nav, chip_filter, toast, item_photo, color_swatch_chip …)
```

## 이 레이어의 규칙

- **의존 방향의 최하단**: `core`는 `features/`, `data/`, `app/`을 import하지 않는다.
  예외로 문구 접근점 `lib/l10n/l10n.dart`는 쓸 수 있다(`item_labels.dart`는 data에 의존하므로 불가).
  상위 레이어 개념(Item, WearEvent 등 도메인 모델)이 필요해지면 위치가 잘못된 것이다.
- **공용 위젯은 디자인 토큰만 사용한다**: `lib/app/theme/`의 토큰 외 하드코딩 색상·간격 금지.
  (theme는 Theme.of(context) / ThemeExtension 경유로 접근한다.)
- 2개 이상의 feature에서 쓰이는 위젯만 `core/widgets/`에 둔다. 단일 feature 전용 위젯은
  해당 `features/<feature>/widgets/`에 둔다.
- 시간 의존 로직은 `DateTime.now()` 직접 호출 대신 `clock.dart`를 주입받는다 (테스트 격리).
- `utils/`의 순수 로직은 `test/unit/`에 단위 테스트를 반드시 갖춘다 (예: `date_formatter_test.dart`).
- **비동기 상태 표시(#48, spec FR-029·FR-030)**: 저장소 스트림 화면은 `widgets/async_state_view.dart`의
  `StreamStateBuilder`(로딩·실패·데이터 분기 + 다시 시도)로 그리고, `AsyncValue`는 `AsyncErrorView` +
  `ref.invalidate`로 재시도한다. 스트림 오류를 `snap.data ?? const []`로 빈 값 처리하지 않는다.
  쓰기 액션은 `widgets/action_guard.dart`의 `ActionGuardMixin.runGuarded`(재진입 차단·진행 상태·실패 토스트)
  또는 `runWithFailureToast`로 감싼다. 진행 표시는 `PrimaryButton(busy:)`·"… 중…" 라벨을 쓴다.

## 터치·모션 컨벤션 (design.md §8)

- **누름 반응**은 테마(`PressFillFactory`)가 `InkWell`에 자동으로 준다. 사진·불투명 배경이 덮는 컨트롤은 잉크가
  가려지므로 `widgets/press_overlay.dart`의 `PressOverlay`를 쓴다. `GestureDetector`로 버튼을 만들지 않는다.
  primary 배경 위의 `InkWell`에는 `splashColor: ClosetimoColors.pressedOnPrimary`를 준다.
- **시간·곡선**은 `ClosetimoMotion`만 쓰고, 자리 이동은 `utils/motion.dart`의 `reduceMotionOf`·`motionDuration`으로 동작 줄이기를 반영한다.
- 조건부로 나타나 아래 내용을 미는 위젯은 `widgets/animated_reveal.dart`의 `AnimatedReveal`로 감싼다.
- **토스트**는 루트 Overlay에 하나만 뜬다. 버튼이 있는 토스트는 루트에 새 라우트가 열리거나(`ActionToastDismisser`) 탭이 바뀌면(셸), 옷장 선택 바가 올라오면 닫힌다. 라우트 없이 하단에 컨트롤을 띄우는 화면은 `dismissActionToast`를 직접 부른다. 비동기 작업 중 호출한 위젯이 사라질 수 있으면 `showClosetimoToastOn`을 쓴다.
- **시트**는 `showModalBottomSheet(useRootNavigator: true)`로 연다. 빼면 하단 탭이 덮이지 않아 시트를 둔 채 탭이 바뀐다.
  메뉴도 같은 이유로 `DropdownButton` 대신 `PopupMenuButton(useRootNavigator: true)`를 쓴다.
  시트 내용은 `SafeArea(top: false)`로 감싼다. `useSafeArea`는 아래쪽(내비게이션 바·홈 인디케이터)을 비워 주지 않는다.

## 접근성 컨벤션 (#49, spec FR-024a·SC-007a)

- **최소 터치 영역 48×48dp**: 시각 크기가 48보다 작은 탭 컨트롤(아이콘 버튼, 체크 원, 칩, 스테퍼 ± 등)은
  시각 크기를 유지한 채 `widgets/min_touch_target.dart`의 `MinTouchTarget(onTap:, child:)`으로 감싼다.
  child가 자신의 InkWell·Semantics를 그대로 갖고, 래퍼는 바깥 여백 탭만 같은 `onTap`으로 전달하며 시맨틱
  노드를 만들지 않는다. 레이아웃이 커진 만큼 주변 패딩을 줄여 시각 위치를 맞춘다.
  처음부터 48 영역 전체가 잉크 영역인 버튼(`TopBar` 아이콘)은 `SizedBox.square(minTouchTarget)` + `Center`로 둔다.
  Material `IconButton`·`PopupMenuButton`은 기본 48 영역이므로 `visualDensity`·`constraints`로 줄이지 않는다.
- **선택 상태 시맨틱**: 색만으로 상태를 표시하지 않는다.
  - 탭·칩·단일 선택 타일: `Semantics(button: true, selected: …)`. 단일 선택 그룹은 `inMutuallyExclusiveGroup: true`.
  - 체크(다중 선택): `Semantics(checked: …)` + 라벨("<옷 이름> 선택"). 비선택도 빈 원/박스 윤곽(`controlOutline`)을 그린다.
  - 타일 전체가 체크 컨트롤이면 타일 노드에 `checked`를 싣고, 장식 표시는 `ExcludeSemantics`로 감싼다.
- **검증**: `test/feature/touch_target_a11y_test.dart`처럼 `tester.getSize`/`getSemantics(...).rect`로 48 이상,
  `isSemantics(isSelected/isChecked)`로 상태, 320dp·`TextScaler.linear(2)`에서 넘침 없음과 탭 동작을 확인한다.
