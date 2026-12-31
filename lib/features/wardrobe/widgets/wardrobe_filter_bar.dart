// US2 T044 — 옷장 검색 + 카테고리 + 정렬 필터바.
// #21 — 첫 줄 타일이 첫 화면에 보이도록 칩을 한 줄 가로 스크롤로 압축하고
// 검색창에 지우기(✕) 버튼을 둔다. #43 — '입을 수 있음' 칩.
// #46 — 같은 줄 끝에 '태그' 칩 하나를 두고 태그 선택은 시트로 접어 둔다.
// 005 — 용도 칩 묶음을 '상세 필터' 시트(세부 종류·색상·계절·용도)로 옮기고,
// '입을 수 있음' 옆에 '이번 계절'(예: '가을 옷') 칩을 둔다(FR-509·510).

import 'package:flutter/material.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/theme/tokens.dart';
import '../../../core/widgets/animated_reveal.dart';
import '../../../core/widgets/chip_filter.dart';
import '../../../core/widgets/min_touch_target.dart';
import '../../../data/models/item.dart';
import '../../../data/models/item_filter.dart';
import '../../../data/models/item_tags.dart';
import '../../../data/repositories/item_repository.dart';
import 'tag_filter_sheet.dart';
import '../../../l10n/item_labels.dart';
import '../../../l10n/l10n.dart';

class WardrobeFilterBar extends StatelessWidget {
  const WardrobeFilterBar({
    required this.searchController,
    required this.scope,
    required this.readyToWear,
    required this.sort,
    required this.onQueryChanged,
    required this.onScopeChanged,
    required this.onReadyToWearChanged,
    required this.onSortChanged,
    required this.currentSeason,
    required this.seasonOnly,
    required this.onSeasonOnlyChanged,
    required this.onOpenDetail,
    this.tagUsages = const [],
    super.key,
  });

  /// 검색창 텍스트. 화면이 소유해 홈 카드 진입 시 함께 비운다(#33).
  final TextEditingController searchController;

  /// 종류·용도 조건(검색어 제외). 종류가 비어 있으면 '전체'.
  final ItemFilter scope;

  /// '입을 수 있음' 조건(#43, spec FR-005a).
  final bool readyToWear;
  final WardrobeSort sort;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<ItemFilter> onScopeChanged;
  final ValueChanged<bool> onReadyToWearChanged;
  final ValueChanged<WardrobeSort> onSortChanged;

  /// 이미 쓴 태그(#46). 비어 있고 선택된 태그도 없으면 '태그' 칩을 숨긴다.
  final List<TagUsage> tagUsages;

  /// 005 FR-510 — 오늘 날짜의 계절과 '이번 계절' 칩 상태.
  final Season currentSeason;
  final bool seasonOnly;
  final ValueChanged<bool> onSeasonOnlyChanged;

  /// 005 FR-509 — 상세 필터 시트를 연다(결과 수 계산에 화면의 전체 조건이 필요하다).
  final VoidCallback onOpenDetail;

  @override
  Widget build(BuildContext context) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 검색 + 상세 필터(005 FR-509: 세부 종류·색상·계절·용도는 시트로 접어 둔다)
        Row(
          children: [
            Expanded(child: _searchField(surfaces)),
            const SizedBox(width: ClosetimoSpacing.sm),
            Material(
              color: scope.detailCount > 0
                  ? ClosetimoColors.primary
                  : surfaces.containerLow,
              borderRadius: BorderRadius.circular(ClosetimoRadius.lg),
              child: IconButton(
                tooltip: scope.detailCount == 0
                    ? context.l10n.detailFilter
                    : context.l10n.detailFilterActive(scope.detailCount),
                onPressed: onOpenDetail,
                icon: Badge(
                  isLabelVisible: scope.detailCount > 0,
                  backgroundColor: ClosetimoColors.onPrimary,
                  textColor: ClosetimoColors.primary,
                  label: Text('${scope.detailCount}'),
                  child: Icon(
                    Icons.tune_rounded,
                    color: scope.detailCount > 0
                        ? ClosetimoColors.onPrimary
                        : ClosetimoColors.ink,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: ClosetimoSpacing.space12),
        // 종류·용도 칩 — #21 한 줄 가로 스크롤(여러 줄 Wrap이 첫 타일을 밀어냈다).
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(
            children: [
              for (final chip in _scopeChips(context)) ...[
                chip,
                const SizedBox(width: ClosetimoSpacing.sm),
              ],
            ],
          ),
        ),
        const SizedBox(height: ClosetimoSpacing.space12),
        // '입을 수 있음' + 정렬 한 줄. 정렬 버튼이 남는 폭을 채우고, 큰 글꼴로 자리가
        // 모자라면 버튼이 찌그러지지 않게 가로로 스크롤한다.
        // 넘칠 때 화면 끝까지 이어 보여 스크롤할 수 있음을 드러낸다(위 칩 줄과 같다).
        LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: IntrinsicWidth(
                child: Row(
                  children: [
                    ChipFilter(
                      label: context.l10n.readyToWear,
                      active: readyToWear,
                      onTap: () => onReadyToWearChanged(!readyToWear),
                    ),
                    const SizedBox(width: ClosetimoSpacing.sm),
                    ChipFilter(
                      label: context.l10n.seasonItems(
                        currentSeason.labelOf(context.l10n),
                      ),
                      active: seasonOnly,
                      onTap: () => onSeasonOnlyChanged(!seasonOnly),
                    ),
                    const SizedBox(width: ClosetimoSpacing.sm),
                    Expanded(
                      child: _SortButton(sort: sort, onChanged: onSortChanged),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        AnimatedReveal(
          child: !seasonOnly
              ? null
              : Padding(
                  padding: const EdgeInsetsDirectional.only(
                    top: ClosetimoSpacing.sm,
                    start: ClosetimoSpacing.space4,
                  ),
                  child: Text(
                    context.l10n.seasonFilterHint(
                      currentSeason.labelOf(context.l10n),
                    ),
                    style: const TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 12,
                      color: ClosetimoColors.muted,
                      height: 1.4,
                    ),
                  ),
                ),
        ),
        // #43 — 앱은 실제 오염을 감지하지 않는다. 기록된 상태 기준임을 밝힌다.
        AnimatedReveal(
          child: !readyToWear
              ? null
              : Padding(
                  padding: const EdgeInsetsDirectional.only(
                    top: ClosetimoSpacing.sm,
                    start: ClosetimoSpacing.space4,
                  ),
                  child: Text(
                    context.l10n.readyFilterHint,
                    style: const TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 12,
                      color: ClosetimoColors.muted,
                      height: 1.4,
                    ),
                  ),
                ),
        ),
      ],
    );
  }

  Widget _searchField(ClosetimoSurfaces surfaces) =>
      ValueListenableBuilder<TextEditingValue>(
        valueListenable: searchController,
        builder: (context, value, _) => TextField(
          controller: searchController,
          onChanged: onQueryChanged,
          // #14 — 모바일 TextField는 바깥을 눌러도 포커스를 유지한다. 포커스를 둔 채
          // 타일·+로 화면을 push하면 pop 시 Navigator가 포커스를 복원해 키보드가
          // 다시 올라오므로, 바깥 탭에서 포커스를 해제한다.
          onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          decoration: InputDecoration(
            hintText: context.l10n.searchHint,
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: ClosetimoColors.muted,
            ),
            // #21 — 입력이 있을 때만 지우기 버튼을 보인다.
            suffixIcon: value.text.isEmpty
                ? null
                : IconButton(
                    tooltip: context.l10n.clearSearch,
                    icon: const Icon(
                      Icons.close_rounded,
                      color: ClosetimoColors.muted,
                    ),
                    onPressed: () {
                      searchController.clear();
                      onQueryChanged('');
                    },
                  ),
            filled: true,
            fillColor: surfaces.containerLow,
            isDense: true,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ClosetimoRadius.lg),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(ClosetimoRadius.lg),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      );

  String _tagChipLabel(AppLocalizations l) => switch (scope.tags.length) {
    0 => l.tagLabel,
    1 => l.tagFilterSingle(scope.tags.single),
    final n => l.tagFilterCount(n),
  };

  Future<void> _pickTags(BuildContext context) async {
    final picked = await showTagFilterSheet(
      context,
      usages: [
        for (final u in tagUsages)
          if (u.activeItemCount > 0) u,
      ],
      selected: scope.tags,
    );
    if (picked != null) onScopeChanged(scope.copyWith(tags: picked));
  }

  List<Widget> _scopeChips(BuildContext context) => [
    ChipFilter(
      label: context.l10n.all,
      active: scope.categories.isEmpty,
      onTap: () => onScopeChanged(scope.copyWith(categories: {})),
    ),
    // #37 — 홈 '그 외' 카드처럼 여러 종류를 합산한 범위로 들어오면
    // 개별 '기타'와 구분되는 합산 칩을 선택 상태로 보여준다.
    if (scope.groupBucket case final bucket?)
      ChipFilter(
        label: context.l10n.bucketAll(bucket.labelOf(context.l10n)),
        active: true,
        onTap: () {},
      ),
    for (final c in Category.selectable)
      ChipFilter(
        label: c.labelOf(context.l10n),
        active: scope.categories.length == 1 && scope.categories.contains(c),
        onTap: () => onScopeChanged(scope.copyWith(categories: {c})),
      ),
    // #46 — 사용자 태그 축(OR). 기본 접힘: 칩 하나로 시트를 연다.
    if (tagUsages.isNotEmpty || scope.tags.isNotEmpty)
      ChipFilter(
        label: _tagChipLabel(context.l10n),
        active: scope.tags.isNotEmpty,
        onTap: () => _pickTags(context),
      ),
  ];
}

/// 버튼에 보이는 짧은 이름. 메뉴에서는 [_sortLabel]로 설명까지 보인다.
String _sortShortLabel(WardrobeSort s, AppLocalizations l) => switch (s) {
  WardrobeSort.statusCleanFirst => l.sortStatusShort,
  WardrobeSort.recentlyWorn => l.sortRecentShort,
  WardrobeSort.mostWorn => l.sortMostWornShort,
};

String _sortLabel(WardrobeSort s, AppLocalizations l) => switch (s) {
  WardrobeSort.statusCleanFirst => l.sortStatus,
  WardrobeSort.recentlyWorn => l.sortRecent,
  WardrobeSort.mostWorn => l.sortMostWorn,
};

/// 정렬 선택. 메뉴를 루트 Navigator에 열어 하단 탭까지 덮는다(DropdownButton은
/// 브랜치에만 열려 메뉴를 둔 채 탭이 바뀐다).
class _SortButton extends StatefulWidget {
  const _SortButton({required this.sort, required this.onChanged});

  final WardrobeSort sort;
  final ValueChanged<WardrobeSort> onChanged;

  @override
  State<_SortButton> createState() => _SortButtonState();
}

class _SortButtonState extends State<_SortButton> {
  final _menu = GlobalKey<PopupMenuButtonState<WardrobeSort>>();

  @override
  Widget build(BuildContext context) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    const textStyle = TextStyle(
      fontFamily: 'Manrope',
      fontSize: 13,
      color: ClosetimoColors.ink,
    );
    return MinTouchTarget(
      onTap: () => _menu.currentState?.showButtonMenu(),
      child: Material(
        color: surfaces.containerLow,
        borderRadius: BorderRadius.circular(ClosetimoRadius.lg),
        child: PopupMenuButton<WardrobeSort>(
          key: _menu,
          tooltip: context.l10n.sortPicker,
          useRootNavigator: true,
          initialValue: widget.sort,
          onSelected: widget.onChanged,
          color: surfaces.containerLowest,
          borderRadius: BorderRadius.circular(ClosetimoRadius.lg),
          constraints: const BoxConstraints.tightFor(
            width: ClosetimoSize.sortMenuWidth,
          ),
          itemBuilder: (_) => [
            for (final s in WardrobeSort.values)
              PopupMenuItem(
                value: s,
                child: Text(
                  _sortLabel(s, context.l10n),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle,
                ),
              ),
          ],
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: ClosetimoSpacing.space12,
              vertical: ClosetimoSpacing.space6,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _sortShortLabel(widget.sort, context.l10n),
                    semanticsLabel: context.l10n.sortLabel(
                      _sortShortLabel(widget.sort, context.l10n),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyle,
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: ClosetimoColors.muted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
