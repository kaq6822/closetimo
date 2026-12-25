# Contract: Navigation Routes

**Date**: 2026-05-18 **Feature**: 001-home-dashboard

본 문서는 옷장이모 MVP의 라우트 계약을 정의한다. 구현은 `lib/app/router.dart`(`go_router`)에 위치한다. 라우트 이름·경로·전환 규칙은 본 문서의 변경 없이 임의 수정될 수 없다(헌법 IV).

---

## 1. 라우트 트리

```text
/ (ShellRoute: 하단 탭 네비게이션 보유)
├── /home          (HomeScreen, tab=home)            US5
├── /wardrobe      (WardrobeScreen, tab=wardrobe)    US2
│     query: ?category=<Category.name>   ← 개별 종류 1개 (예: etc = 개별 '기타')
│            ?group=<HomeBucket.name>    ← 합산 범위 (홈 '그 외' 카드: group=others)
│            ?purpose=<ItemPurpose.name>[,…] ← 용도 축(OR), 종류와 AND
│            ?tag=<태그>[,…]              ← 사용자 태그 축(OR), 다른 축과 AND (#46)
│            ?sub=<세부 종류 코드>[,…]      ← 세부 종류 축(OR) (005)
│            ?color=<색상 코드>[,…]         ← 색상 축(OR) (005)
│            ?season=<Season.name>[,…]    ← 계절 축(OR) (005). '이번 계절' 칩은 화면 State라 싣지 않는다
├── /laundry       (LaundryScreen, tab=laundry)      US4
└── /settings      (SettingsScreen, tab=settings)    US5

(전체 화면 push 라우트, 하단 탭 위에 덮음)
/item/:id         (ItemDetailScreen)                 US3
/add-item         (AddItemScreen, 모달 transition)   US1
/item/:id/edit    (AddItemScreen(editId), 모달)      002
/archive          (ArchiveScreen, 보관함)            #44
/tags             (TagManageScreen, 태그 관리)       #46
/sort-items       (SortItemsScreen, 정리하기)        005
      query: ?ids=<Item.id>[,…]  ← 정리할 옷(여러 장 등록 직후). 없으면 활성 미분류 옷 전체
```

## 2. 진입점 & 초기 경로

- 앱 부트(`main.dart`) 시: `UserPreferences.lastTab`을 읽어 `/home`, `/wardrobe`, `/laundry`, `/settings` 중 하나로 redirect(FR-022). 값이 null이면 `/home`.
- 탭 전환 시 `UserPreferences.lastTab` 즉시 영속화.

## 3. 전환 규칙

| 출발 | 트리거 | 도착 | 부수 효과 |
|---|---|---|---|
| `/wardrobe` 또는 `/home` 상단바 `+` | 탭 | `/add-item` | 모달 push (slide-up) |
| `/add-item` "등록하기" 성공 | 자동 | pop → 직전 화면 | Toast: "새 옷이 옷장에 등록됐어요" |
| `/add-item` "저장하고 다음 옷 등록" 성공 | 탭 | 같은 화면 유지 | 폼 초기화(직전 종류 유지) + 상단 Toast: "저장했어요. 다음 옷을 등록해 주세요" (FR-001a) |
| `/add-item` 저장 실패 | 자동 | 같은 화면 유지 | 입력 유지 + Toast: "등록에 실패했어요" (Item 미생성, FR-001b) |
| `/add-item` "여러 장 한 번에 등록" 완료(005 FR-505) | 자동 | `/sort-items?ids=…` (현재 화면 교체) | Toast: "N벌을 만들었어요" |
| 홈 "정리 대기 N벌" 카드(005 FR-508) | 탭 | `/sort-items` | push |
| `/sort-items` 마지막 카드 저장·"끝내기" | 탭 | pop → 직전 화면 | Toast: "N벌을 정리했어요" |
| `/home` 세탁 바구니 "세탁 화면으로" | 탭 | `/laundry` (`goNamed`) | 탭 전환(FR-021) |
| `/wardrobe` 그리드 타일 | 탭 | `/item/:id` | hero-image transition(선택) |
| `/home` 최근 옷 카드 | 탭 | `/item/:id` | 동일 |
| `/home` 카테고리 카드(아우터·상의·하의) | 탭 | `/wardrobe?category=top` 등 | 탭 전환 + 필터 사전 적용(FR-019) |
| `/home` '그 외' 카드 | 탭 | `/wardrobe?group=others` | 카드 집계와 같은 합산 범위로 이동, 옷장에 `그 외 전체` 칩 선택 표시(#37) |
| `/wardrobe` 종류·용도 칩 | 탭 | `/wardrobe?category=<Category.name>[&purpose=…]` (전체는 쿼리 없음) | 같은 화면 유지, 쿼리를 칩 선택과 동기화 — 이후 같은 홈 카드 재탭도 필터 변경으로 감지(#13) |
| 하단 탭 `옷장` (다른 탭에서) | 탭 | 옷장 브랜치의 마지막 위치(`/wardrobe?category=…` 포함) | 칩 필터·스크롤 유지(#13) |
| 하단 탭 `옷장` (이미 옷장 탭) | 재탭 | `/wardrobe` (쿼리 없음) | 브랜치 초기 위치로 복귀 → 필터 전체로 초기화(#13) |
| `/item/:id` "착용 기록하기" | 탭 | 전환 없음(상세 유지, 데이터만 갱신) | Toast(상단): "오늘의 착용이 기록되었어요" (US3 AC1, #15) |
| `/item/:id` 백 버튼 | 탭 | pop | 변경사항 자동 저장 |
| `/laundry` "세탁 완료 처리" | 탭 | 같은 화면 유지 | 항목 제거 + Toast: "N점의 세탁이 완료됐어요" |
| `/settings` 옷 관리 > `보관함` | 탭 | `/archive` | `pushNamed(Routes.archive)` (#44) |
| `/settings` 옷 관리 > `태그 관리` | 탭 | `/tags` | `pushNamed(Routes.tags)` (#46) |
| `/tags` 태그 `이름 변경` | 탭 → 다이얼로그 → (같은 이름이 있으면 병합 확인) | 같은 화면 유지 | Toast: "'<새 이름>'(으)로 이름을 바꿨어요" / "'<이름>' 태그로 합쳤어요" |
| `/tags` 태그 `삭제` | 탭 → 다이얼로그("옷과 착용 기록은 그대로 남아요") → `지우기` | 같은 화면 유지 | Toast: "'<이름>' 태그를 지웠어요" |
| `/wardrobe` `태그` 칩 | 탭 → 시트에서 다중 선택 → 적용 | `/wardrobe?…&tag=<a,b>` | 쿼리를 선택과 동기화(#46) |
| `/wardrobe` `조건 초기화` | 탭 | `/wardrobe` (쿼리 없음) | 검색어·'입을 수 있음'·종류·용도·태그 모두 해제(#46) |
| `/wardrobe` 선택 바 `태그` | 탭 → 시트(붙이기/떼기) | 같은 화면 유지 | 선택 종료 + Toast: "N벌에 '<태그>' 태그를 붙였어요" / "N벌에서 '<태그>' 태그를 뗐어요" (#46) |
| 하단 탭(현재 탭) | 다시 탭 | 같은 탭 | 맨 위로 스크롤만 한다(필터·검색어·선택 유지). iOS 상태바 탭도 같다 |
| `/wardrobe` 선택 모드 | 시스템 뒤로 가기 | 같은 화면 유지 | 선택 종료(FR-008b). 시트가 떠 있으면 시트를 먼저 닫는다 |
| `/archive` 항목 | 탭 | `/item/:id` | 보관 안내·복원 버튼이 있는 상세 |
| `/archive` 항목 `꺼내기` | 탭 | 같은 화면 유지 | 목록에서 제거 + Toast: "<이름>을(를) 옷장으로 꺼냈어요" |
| `/item/:id` 메뉴 `보관하기` | 탭 → 다이얼로그(사유 선택, 선택 사항) → `보관` | 상세 유지(보관 안내 표시) | Toast(상단): "보관함으로 옮겼어요. 기록은 그대로 남아요" (#44) |
| `/item/:id` 메뉴·버튼 `옷장으로 꺼내기` | 탭 | 상세 유지 | Toast(상단): "옷장으로 다시 꺼냈어요" (#44) |
| `/item/:id` 메뉴 `삭제하기` | 탭 → 다이얼로그("기록까지 모두 지워지고 되돌릴 수 없어요") → `삭제` | 옷장 탭 | 002 FR-012 |

### 3.1 옷장 쿼리 해석 규칙 (#37·#41)

- 코덱은 `lib/app/router.dart`의 `wardrobeFilterFromQuery` / `wardrobeQueryParameters`가 단일 구현이다.
- `group`이 있으면 `category`보다 우선한다. 알 수 없는 값은 무시(전체)한다.
- 과거 링크 호환을 위해 `category`는 한국어 라벨(`상의` 등)도 받는다.
- 검색어와 '입을 수 있음'(`ItemFilter.readyToWear`, #43)은 URL에 싣지 않는다(화면 State).
- `tag`는 쉼표로 구분한 태그 목록이다(#46). 태그 정규화가 쉼표를 허용하지 않으므로 구분이 모호하지 않다.
  `normalizeTags`로 다시 정규화하며, 빈 값은 무시한다. 출력은 이름순 정렬.
- 홈 카드 진입으로 쿼리의 필터가 바뀌면 옷장은 검색어·'입을 수 있음'·다중 선택을 초기화한다(#33, FR-006a).

## 4. 가드 / 검증

- `/item/:id`에서 `id`에 해당하는 Item이 존재하지 않으면 즉시 pop + 토스트 "옷을 찾을 수 없어요" (US3 안전망, spec edge case는 직접 명시되지 않았으나 방어 코드로 요구).
- `/add-item` 폼이 dirty(사용자가 어떤 필드든 수정)인 상태에서 백 버튼을 누르면 `AlertDialog`로 확인("작성 중인 내용이 사라져요. 나가시겠어요?"). 헌법 I(흐름 단순화) 균형 — 데이터 유실 방어가 더 큰 가치.

## 5. 딥링크

- v1 범위 밖. 모든 외부 진입은 `/` → `/home`으로 redirect.

## 6. 라우트 이름 상수

라우트 이름은 `lib/app/router.dart`의 상수로 노출:

```dart
abstract final class Routes {
  static const home = 'home';
  static const wardrobe = 'wardrobe';
  static const laundry = 'laundry';
  static const settings = 'settings';
  static const itemDetail = 'itemDetail';
  static const addItem = 'addItem';
  static const editItem = 'editItem';
  static const archive = 'archive';     // #44
  static const tags = 'tags';           // #46
  static const sortItems = 'sortItems'; // 005
}
```

문자열 리터럴 `'/wardrobe'`을 직접 사용하는 것을 금지(린트 규칙 또는 코드 리뷰로 강제).

---

**Status**: 라우트 계약 확정.
