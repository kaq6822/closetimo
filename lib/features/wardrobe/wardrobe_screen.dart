// US2 T045 — 옷장 탭. 검색·필터·정렬 + 2 컬럼 그리드.
// #43 — '입을 수 있음' 필터, 타일 빠른 동작, 다중 선택 바(FR-005a·008a·008b).
// #39 — 선택 바 '착용 기록'(FR-008c)은 selection/wear_record_action.dart.
// #48 FR-029 — 로딩·읽기 실패를 빈 옷장·검색 무결과와 구분한다.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../app/theme/tokens.dart';
import '../../core/utils/clock.dart';
import '../../core/widgets/action_guard.dart';
import '../../core/widgets/animated_reveal.dart';
import '../../core/widgets/async_state_view.dart';
import '../../core/widgets/toast.dart';
import '../../core/widgets/top_bar.dart';
import '../../data/models/item.dart';
import '../../data/models/item_filter.dart';
import '../../data/providers/app_providers.dart';
import '../../data/repositories/item_repository.dart';
import 'filter_summary.dart';
import 'selection/bulk_tag_action.dart';
import 'selection/item_selection.dart';
import 'selection/selection_action_bar.dart';
import 'selection/selection_bar_host.dart';
import 'selection/wear_record_action.dart';
import 'widgets/detail_filter_sheet.dart';
import 'widgets/filter_result_bar.dart';
import 'widgets/garment_tile.dart';
import 'widgets/wardrobe_filter_bar.dart';
import '../../l10n/item_labels.dart';
import '../../l10n/l10n.dart';

class WardrobeScreen extends ConsumerStatefulWidget {
  const WardrobeScreen({this.initialFilter = const ItemFilter(), super.key});

  /// 라우트 쿼리에서 온 종류·용도 조건(검색어 제외). 홈 카드 진입 시 카드의
  /// 집계 범위와 같다(#37).
  final ItemFilter initialFilter;

  @override
  ConsumerState<WardrobeScreen> createState() => _WardrobeScreenState();
}

class _WardrobeScreenState extends ConsumerState<WardrobeScreen> {
  /// 종류·용도 조건. 검색어는 [_query]로 따로 관리한다.
  late ItemFilter _scope = widget.initialFilter;
  String _query = '';

  /// '입을 수 있음'(#43). 검색어처럼 URL에 싣지 않는 화면 State다.
  bool _readyToWear = false;

  /// '이번 계절'(005 FR-510). URL에 싣지 않는 화면 State다.
  bool _seasonOnly = false;
  WardrobeSort _sort = WardrobeSort.statusCleanFirst;

  /// 검색창 텍스트. 홈 카드 진입으로 검색어를 비울 때 화면 표시도 맞춘다(#33).
  final TextEditingController _searchController = TextEditingController();

  /// 마지막으로 그린 목록. 다중 선택의 "모두 선택"·바구니 담기 대상 계산에 쓴다.
  List<Item> _visibleItems = const [];

  /// 그리드가 sliver로 바뀌면 스크롤 위치가 콘텐츠 축소 시 남는다.
  /// 마지막 옷을 삭제하면 그리드가 사라져 화면 높이가 확 줄고, 스크롤이
  /// 되감기지 않으면 "내 옷장" 제목이 화면 위로 밀려난 빈 화면이 보인다.
  /// 옷장이 비면 최상단으로 되돌린다.
  /// 셸이 물려준 탭 스크롤을 써야 탭 다시 누르기·상태바 탭이 동작한다.
  ScrollController? get _scrollController =>
      PrimaryScrollController.maybeOf(context);

  /// 길게 눌러 선택을 시작한 타일. 선택 바가 올라오는 동안 화면 안에 붙잡아 둔다.
  BuildContext? _anchorTile;

  void _keepAnchorVisible() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final tile = _anchorTile;
      if (!mounted || tile == null || !tile.mounted) return;
      Scrollable.ensureVisible(
        tile,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
    });
  }

  void _jumpToTop() {
    final scroll = _scrollController;
    if (scroll != null && scroll.hasClients) scroll.jumpTo(0);
  }

  /// 선택 모드의 시스템 뒤로 가기. go_router는 셸 브랜치 루트의 PopScope를 부르지
  /// 않아 앱이 닫히므로 여기서 먼저 받는다. 다른 탭이나 위에 뜬 화면·시트가 있으면
  /// 넘긴다.
  Future<bool> _onSystemBack() async {
    if (!ref.read(wardrobeSelectionProvider).active) return false;
    if (!TickerMode.valuesOf(context).enabled) return false;
    final shellContext = Navigator.of(context).context;
    final covered =
        !(ModalRoute.of(context)?.isCurrent ?? true) ||
        !(ModalRoute.of(shellContext)?.isCurrent ?? true);
    if (covered) return false;
    ref.read(wardrobeSelectionProvider.notifier).exit();
    return true;
  }

  @override
  void didUpdateWidget(WardrobeScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // indexedStack 셸이 State를 보존하므로, 홈 카테고리 카드가 새 `?category=`로
    // 진입하면 여기서 필터를 맞춘다(FR-019). 칩 선택은 URL에 먼저 반영되므로
    // `_category`와 같으면 건드리지 않는다. 목록이 통째로 바뀌므로 맨 위로 올린다.
    final next = widget.initialFilter;
    if (next != oldWidget.initialFilter && next != _scope) {
      _scope = next;
      // #33 — 이전 검색어·'입을 수 있음'이 남으면 카드 범위와 다른(빈) 목록이
      // 보인다. 카드 집계와 같은 범위가 되도록 함께 초기화한다(FR-006a).
      _query = '';
      _readyToWear = false;
      _seasonOnly = false;
      _searchController.clear();
      // 탭 전환 중 build 단계에서 호출되므로 레이아웃이 끝난 뒤 이동한다.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ref.read(wardrobeSelectionProvider.notifier).exit();
        _jumpToTop();
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// 옷장이 비었을 때만 스크롤을 초기화한다.
  ///
  /// build 중 `jumpTo`를 부르면 "setState/build 중 스크롤 위치 변경" 오류가
  /// 나므로 다음 프레임으로 미룬다.
  void _resetScrollIfEmpty(List<Item> items) {
    if (items.isNotEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _jumpToTop();
    });
  }

  /// 칩 선택을 `?category=`에도 반영해, 이후 홈 카드가 같은 카테고리로
  /// 다시 진입해도 쿼리 변화로 감지되게 한다.
  void _onScopeChanged(ItemFilter scope) {
    setState(() => _scope = scope);
    context.goNamed(
      Routes.wardrobe,
      queryParameters: wardrobeQueryParameters(scope),
    );
  }

  /// 목록이 바뀌면 보이지 않게 된 옷을 선택에서 뺀다(FR-008b).
  void _syncSelection(List<Item> items) {
    _visibleItems = items;
    if (!ref.read(wardrobeSelectionProvider).active) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref
          .read(wardrobeSelectionProvider.notifier)
          .retainOnly(_visibleItems.map((i) => i.id));
    });
  }

  /// 선택한 옷 중 바구니에 없는 옷만 담는다(이미 담긴 옷은 토글로 빼지 않는다).
  Future<void> _addSelectedToLaundry(Set<int> ids) async {
    final laundry = ref.read(laundryRepositoryProvider);
    final targets = [
      for (final i in _visibleItems)
        if (ids.contains(i.id) && !i.inLaundry) i.id,
    ];
    // #48 FR-030 — 쓰기 실패를 알리고 선택을 유지한다.
    final ok = await runWithFailureToast(context, () async {
      for (final id in targets) {
        await laundry.toggle(id);
      }
    }, failureMessage: context.l10n.addToBasketFailed);
    if (!ok || !mounted) return;
    ref.read(wardrobeSelectionProvider.notifier).exit();
    showClosetimoToast(
      context,
      targets.isEmpty
          ? context.l10n.allInBasketAlready
          : context.l10n.itemsAddedToBasket(targets.length),
    );
  }

  /// 검색어·'입을 수 있음'·종류·용도·태그 조건을 모두 지운다(#46 결과 초기화).
  void _resetFilters() {
    _searchController.clear();
    setState(() {
      _query = '';
      _readyToWear = false;
      _seasonOnly = false;
    });
    _onScopeChanged(const ItemFilter());
  }

  /// 005 FR-509 — 상세 필터 시트. 결과 수는 지금 화면의 모든 조건으로 센다.
  Future<void> _openDetailFilter(ItemFilter current) async {
    final picked = await showDetailFilterSheet(context, filter: current);
    if (picked == null || !mounted) return;
    _onScopeChanged(
      _scope.copyWith(
        subTypes: picked.subTypes,
        colors: picked.colors,
        seasons: picked.seasons,
        purposes: picked.purposes,
      ),
    );
  }

  /// 결과 목록 sliver. 비어 있으면 옷장이 빈 경우와 검색 무결과를 구분한다.
  Widget _buildResults(ItemFilter filter, List<Item> items) {
    if (items.isEmpty) {
      // 검색어·필터 없이 비어 있으면 옷장 자체가 빈 것이므로
      // "검색 무결과"와 구분해 첫 등록을 유도한다.
      final filtered = filter.isActive;
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: ClosetimoSpacing.space60,
          ),
          child: Center(
            child: Text(
              filtered
                  ? context.l10n.noSearchResults
                  : context.l10n.wardrobeEmpty,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 14,
                color: ClosetimoColors.muted,
                height: 1.5,
              ),
            ),
          ),
        ),
      );
    }
    return SliverPadding(
      // 마지막 타일이 하단 탭바와 겹치지 않도록 그리드 끝에 여백을 둔다.
      padding: const EdgeInsetsDirectional.only(
        start: ClosetimoSpacing.lg,
        end: ClosetimoSpacing.lg,
        bottom: ClosetimoSpacing.space76,
      ),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: ClosetimoSpacing.space14,
          crossAxisSpacing: ClosetimoSpacing.space14,
          childAspectRatio: 0.66,
        ),
        delegate: SliverChildBuilderDelegate(
          (ctx, i) => GarmentTile(
            item: items[i],
            onSelectionStart: (tile) => _anchorTile = tile,
          ),
          childCount: items.length,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(itemRepositoryProvider);
    final currentSeason = Season.ofMonth(ref.watch(clockProvider).now().month);
    final filter = _scope.copyWith(
      query: _query,
      texts: LocalizedAttributeTexts(context.l10n),
      readyToWear: _readyToWear,
      season: _seasonOnly ? currentSeason : null,
    );
    final selection = ref.watch(wardrobeSelectionProvider);
    // 선택 바는 라우트 없이 올라오므로 토스트의 실행 취소가 바의 버튼을 가린다.
    ref.listen(wardrobeSelectionProvider.select((s) => s.active), (_, active) {
      if (active) dismissActionToast();
    });
    // 선택 모드에서 시스템 뒤로 가기는 앱을 닫지 않고 선택만 끝낸다.
    // PopScope는 Android 예측형 뒤로 가기에 "앱이 처리한다"고 알리는 역할이고,
    // 실제 처리는 BackButtonListener가 한다.
    return BackButtonListener(
      onBackButtonPressed: _onSystemBack,
      child: PopScope(
        canPop: !selection.active,
        child: Column(
          children: [
            TopBar(
              rightSlot: TopBarPlusAction(
                onTap: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  context.pushNamed(Routes.addItem);
                },
              ),
            ),
            Expanded(
              // 전체 화면을 하나의 스크롤 뷰로 두고 그리드는 sliver로 끼운다.
              // 이전 구현은 `SingleChildScrollView` 안에
              // `GridView.builder(shrinkWrap: true, NeverScrollableScrollPhysics)`
              // 를 넣어, 스크롤 여부와 무관하게 100개 타일을 전부 한 번에
              // 레이아웃·페인트했다(T080 측정에서 첫 프레임 build 20ms로 확인).
              // sliver 그리드는 화면에 보이는 타일만 빌드한다.
              child: CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      ClosetimoSpacing.lg,
                      ClosetimoSpacing.md,
                      ClosetimoSpacing.lg,
                      0,
                    ),
                    sliver: SliverList.list(
                      children: [
                        Text(
                          context.l10n.myWardrobe,
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        // #21 — 헤더를 줄여 첫 줄 타일이 첫 화면에 보이게 한다.
                        const SizedBox(height: ClosetimoSpacing.space4),
                        Text(
                          context.l10n.wardrobeIntro,
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 13,
                            color: ClosetimoColors.muted,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: ClosetimoSpacing.md),
                        WardrobeFilterBar(
                          searchController: _searchController,
                          scope: _scope,
                          readyToWear: _readyToWear,
                          sort: _sort,
                          onQueryChanged: (v) => setState(() => _query = v),
                          onScopeChanged: _onScopeChanged,
                          onReadyToWearChanged: (v) =>
                              setState(() => _readyToWear = v),
                          onSortChanged: (s) => setState(() => _sort = s),
                          currentSeason: currentSeason,
                          seasonOnly: _seasonOnly,
                          onSeasonOnlyChanged: (v) =>
                              setState(() => _seasonOnly = v),
                          onOpenDetail: () => _openDetailFilter(filter),
                          tagUsages:
                              ref.watch(tagUsageProvider).valueOrNull ??
                              const [],
                        ),
                        const SizedBox(height: ClosetimoSpacing.md),
                      ],
                    ),
                  ),
                  StreamStateBuilder<List<Item>>(
                    stream: () =>
                        repo.watchFiltered(filter: filter, sort: _sort),
                    streamKey: (repo, filter, _sort),
                    errorMessage: context.l10n.wardrobeLoadFailed,
                    wrapState: (child) => SliverToBoxAdapter(child: child),
                    builder: (ctx, items) {
                      _resetScrollIfEmpty(items);
                      _syncSelection(items);
                      final results = _buildResults(filter, items);
                      // #46 — 조건이 걸려 있으면 결과 수와 초기화를 목록 위에 보인다.
                      return SliverMainAxisGroup(
                        slivers: [
                          SliverToBoxAdapter(
                            child: AnimatedReveal(
                              child: filter.isActive
                                  ? FilterResultBar(
                                      count: items.length,
                                      onReset: _resetFilters,
                                    )
                                  : null,
                            ),
                          ),
                          results,
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
            SelectionBarHost(
              onEntering: _keepAnchorVisible,
              bar: !selection.active
                  ? null
                  : SelectionActionBar(
                      count: selection.count,
                      filterSummary: describeItemFilter(filter, context.l10n),
                      onSelectAll: () => ref
                          .read(wardrobeSelectionProvider.notifier)
                          .selectAll(_visibleItems.map((i) => i.id)),
                      onClear: () =>
                          ref.read(wardrobeSelectionProvider.notifier).clear(),
                      onExit: () =>
                          ref.read(wardrobeSelectionProvider.notifier).exit(),
                      actions: [
                        SelectionAction(
                          label: context.l10n.addToBasketShort,
                          icon: Icons.local_laundry_service_outlined,
                          onPressed: () => _addSelectedToLaundry(selection.ids),
                        ),
                        wearRecordSelectionAction(context, ref, selection.ids),
                        // #46 — 여러 옷에 태그 일괄 붙이기·떼기.
                        bulkTagAction(
                          context,
                          ref,
                          selected: () => [
                            for (final i in _visibleItems)
                              if (ref
                                  .read(wardrobeSelectionProvider)
                                  .contains(i.id))
                                i,
                          ],
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
