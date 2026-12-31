// 세탁 대기 목록. 005 FR-512 그룹 표시 + 빠진 항목을 접으며 내보내는 처리.
//
// 저장소 스트림은 완료된 옷을 바로 뺀 목록을 준다. 그대로 그리면 다음 옷이 같은
// 자리로 한 프레임에 올라와 무엇이 처리됐는지 알 수 없으므로, 빠진 옷을 잠시 더
// 그리며 높이를 줄인다.

import 'package:flutter/material.dart';

import '../../../app/theme/tokens.dart';
import '../../../core/utils/motion.dart';
import '../../../core/widgets/animated_reveal.dart';
import '../../../data/models/item.dart';
import '../../../data/models/item_attributes.dart';
import 'laundry_tile.dart';
import '../../../l10n/item_labels.dart';
import '../../../l10n/l10n.dart';

/// [current]에 [previous]에만 있던 항목을 원래 자리 근처로 끼워 넣는다.
List<Item> mergeLeavingItems(List<Item> previous, List<Item> current) {
  final merged = [...current];
  final ids = {for (final i in current) i.id};
  for (final (index, item) in previous.indexed) {
    if (ids.contains(item.id)) continue;
    final before = index == 0 ? null : previous[index - 1].id;
    final at = before == null
        ? 0
        : merged.indexWhere((i) => i.id == before) + 1;
    merged.insert(at, item);
  }
  return merged;
}

class BasketList extends StatefulWidget {
  const BasketList({
    required this.items,
    required this.selection,
    required this.onToggle,
    required this.onToggleGroup,
    required this.onToggleAll,
    super.key,
  });

  final List<Item> items;
  final Set<int> selection;
  final ValueChanged<int> onToggle;
  final ValueChanged<Iterable<int>> onToggleGroup;
  final VoidCallback onToggleAll;

  @override
  State<BasketList> createState() => _BasketListState();
}

class _BasketListState extends State<BasketList> {
  /// 화면에 그리는 목록. 나가는 중인 옷도 들어 있다.
  late List<Item> _shown = widget.items;
  final Set<int> _leaving = {};

  @override
  void didUpdateWidget(BasketList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (identical(widget.items, oldWidget.items)) return;
    // 다른 탭·화면에 가려져 있으면 지난 상태를 보여 줄 이유가 없다.
    if (reduceMotionOf(context) || !TickerMode.valuesOf(context).enabled) {
      _leaving.clear();
      _shown = widget.items;
      return;
    }
    _shown = mergeLeavingItems(_shown, widget.items);
    final live = {for (final i in widget.items) i.id};
    _leaving
      ..clear()
      ..addAll([
        for (final i in _shown)
          if (!live.contains(i.id)) i.id,
      ]);
  }

  void _onCollapsed(int id) => setState(() {
    if (!_leaving.remove(id)) return;
    _shown = [
      for (final i in _shown)
        if (i.id != id) i,
    ];
  });

  @override
  Widget build(BuildContext context) {
    if (_shown.isEmpty) return const _EmptyBasket();
    final items = widget.items;
    final byGroup = <WashGroup, List<Item>>{};
    for (final i in _shown) {
      byGroup.putIfAbsent(i.washGroup, () => []).add(i);
    }
    // 그룹이 하나뿐이면 머리말을 두지 않는다. 나가는 옷은 세지 않는다.
    final live = <WashGroup, List<int>>{};
    for (final i in items) {
      live.putIfAbsent(i.washGroup, () => []).add(i.id);
    }
    final allSelected = widget.selection.length == items.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                context.l10n.laundryWaiting(items.length),
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 14,
                  color: ClosetimoColors.muted,
                ),
              ),
            ),
            TextButton(
              onPressed: items.isEmpty ? null : widget.onToggleAll,
              child: Text(
                allSelected
                    ? context.l10n.clearSelection
                    : context.l10n.selectAll,
              ),
            ),
          ],
        ),
        const SizedBox(height: ClosetimoSpacing.space12),
        for (final g in WashGroup.values)
          if (byGroup[g] case final members?) ...[
            AnimatedReveal(
              key: ValueKey('basket-group-${g.name}'),
              child: live.length > 1 && live.containsKey(g)
                  ? _GroupHeader(
                      group: g,
                      count: live[g]!.length,
                      allSelected: live[g]!.every(widget.selection.contains),
                      onToggle: () => widget.onToggleGroup(live[g]!),
                    )
                  : null,
            ),
            for (final it in members)
              _CollapseOnLeave(
                key: ValueKey('basket-item-${it.id}'),
                leaving: _leaving.contains(it.id),
                onCollapsed: () => _onCollapsed(it.id),
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: ClosetimoSpacing.space12,
                  ),
                  child: LaundryTile(
                    item: it,
                    selected: widget.selection.contains(it.id),
                    onToggleSelection: () => widget.onToggle(it.id),
                  ),
                ),
              ),
          ],
      ],
    );
  }
}

/// [leaving]이 되면 흐려지며 높이를 줄이고, 끝나면 [onCollapsed]를 부른다.
class _CollapseOnLeave extends StatefulWidget {
  const _CollapseOnLeave({
    required this.leaving,
    required this.onCollapsed,
    required this.child,
    super.key,
  });

  final bool leaving;
  final VoidCallback onCollapsed;
  final Widget child;

  @override
  State<_CollapseOnLeave> createState() => _CollapseOnLeaveState();
}

class _CollapseOnLeaveState extends State<_CollapseOnLeave>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctl = AnimationController(
    vsync: this,
    duration: ClosetimoMotion.standard,
    value: 1,
  );
  late final CurvedAnimation _curve = CurvedAnimation(
    parent: _ctl,
    curve: Curves.easeInOutCubic,
  );

  @override
  void initState() {
    super.initState();
    _ctl.addStatusListener((status) {
      if (status == AnimationStatus.dismissed && widget.leaving) {
        widget.onCollapsed();
      }
    });
  }

  @override
  void didUpdateWidget(_CollapseOnLeave oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.leaving == oldWidget.leaving) return;
    widget.leaving ? _ctl.reverse() : _ctl.forward();
  }

  @override
  void dispose() {
    _curve.dispose();
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: widget.leaving,
      child: ExcludeSemantics(
        excluding: widget.leaving,
        child: AnimatedBuilder(
          animation: _curve,
          // 평소에는 카드 그림자가 잘리지 않게 자르지 않는다.
          builder: (context, child) => ClipRect(
            clipBehavior: _ctl.isCompleted ? Clip.none : Clip.hardEdge,
            child: Align(
              alignment: Alignment.topCenter,
              heightFactor: _curve.value,
              child: Opacity(opacity: _curve.value, child: child),
            ),
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

class _EmptyBasket extends StatelessWidget {
  const _EmptyBasket();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: ClosetimoSpacing.space60),
      child: Center(
        child: Text(
          context.l10n.laundryEmpty,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 14,
            color: ClosetimoColors.muted,
          ),
        ),
      ),
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({
    required this.group,
    required this.count,
    required this.allSelected,
    required this.onToggle,
  });

  final WashGroup group;
  final int count;
  final bool allSelected;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: ClosetimoSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${group.labelOf(context.l10n)} $count',
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: ClosetimoColors.ink,
              ),
            ),
          ),
          Semantics(
            label:
                '${group.labelOf(context.l10n)} ${allSelected ? context.l10n.clearGroup : context.l10n.selectGroup}',
            excludeSemantics: true,
            button: true,
            child: TextButton(
              onPressed: onToggle,
              child: Text(
                allSelected
                    ? context.l10n.clearGroup
                    : context.l10n.selectGroup,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
