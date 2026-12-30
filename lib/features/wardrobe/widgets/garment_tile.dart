// US2 T043 — 옷장 그리드 단일 타일.
// #43 — 빠른 동작 메뉴(착용 기록·바구니 담기/빼기, FR-008a)와 다중 선택(FR-008b).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_theme.dart';
import '../../../app/theme/tokens.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/action_guard.dart';
import '../../../core/widgets/press_overlay.dart';
import '../../../core/widgets/color_swatch_chip.dart';
import '../../../core/widgets/status_label.dart';
import '../../../core/widgets/toast.dart';
import '../../../core/widgets/item_photo.dart';
import '../../../data/models/item.dart';
import '../../../data/models/item_attributes.dart';
import '../../../data/providers/app_providers.dart';
import '../../../data/repositories/event_repository.dart';
import '../selection/item_selection.dart';
import '../../../l10n/l10n.dart';

enum _QuickAction { recordWear, toggleLaundry }

class GarmentTile extends ConsumerWidget {
  const GarmentTile({required this.item, this.onSelectionStart, super.key});

  final Item item;

  /// 길게 눌러 선택을 시작할 때 이 타일의 context를 넘긴다.
  final ValueChanged<BuildContext>? onSelectionStart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    final showCleanBadge = item.wearSinceWash == 0;
    final showDirtyBadge = item.status == ItemStatus.dirty;
    final (selecting, selected) = ref.watch(
      wardrobeSelectionProvider.select((s) => (s.active, s.contains(item.id))),
    );
    final selection = ref.read(wardrobeSelectionProvider.notifier);
    // #49 — 선택 모드에서는 타일 전체가 체크 컨트롤이므로 checked 상태를 타일
    // 노드에 싣는다(우상단 표시는 시각 단서일 뿐 별도 노드로 읽지 않는다).
    return Semantics(
      container: true,
      checked: selecting ? selected : null,
      child: Material(
        color: selected
            ? ClosetimoColors.primarySoft
            : surfaces.containerLowest,
        borderRadius: BorderRadius.circular(ClosetimoRadius.xl),
        clipBehavior: Clip.antiAlias,
        // 사진 위에도 누름 반응이 보이도록 잉크를 덮고, ⋮ 메뉴는 그 위에 둔다.
        child: Stack(
          fit: StackFit.passthrough,
          children: [
            PressOverlay(
              onTap: selecting
                  ? () => selection.toggle(item.id)
                  : () => context.pushNamed(
                      Routes.itemDetail,
                      pathParameters: {'id': '${item.id}'},
                    ),
              onLongPress: selecting
                  ? () => selection.toggle(item.id)
                  : () {
                      onSelectionStart?.call(context);
                      selection.start(item.id);
                    },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: 1 / 1.05,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          ItemPhoto(
                            imagePath: item.displayImagePath,
                            cutout: item.showsCutout,
                            originalPath: item.imagePath,
                            fallback: Color(item.fallbackColor),
                            // 2x retina 기준 240lp 그리드 타일에 충분하며 1600px 원본을
                            // 매 스크롤 디코딩하지 않도록 막는다(SC-004 가드).
                            cacheWidth: 480,
                          ),
                          if (showCleanBadge || showDirtyBadge)
                            PositionedDirectional(
                              top: 10,
                              start: 10,
                              // 오른쪽 위 메뉴 버튼에 가리지 않게 그 앞까지만 쓰고, 긴 번역은 줄인다.
                              end:
                                  ClosetimoSize.minTouchTarget +
                                  ClosetimoSpacing.sm,
                              child: Align(
                                alignment: AlignmentDirectional.topStart,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: StatusLabel(
                                    variant: showCleanBadge
                                        ? StatusLabelVariant.clean
                                        : StatusLabelVariant.dirty,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      ClosetimoSpacing.space14,
                      ClosetimoSpacing.space14,
                      ClosetimoSpacing.space14,
                      ClosetimoSpacing.md,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontFamily: 'Manrope',
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: ClosetimoColors.ink,
                                ),
                              ),
                            ),
                            // 005 — 색상 점(장식). 색 이름은 상세·검색에서 확인한다.
                            for (final code in item.colors)
                              if (ItemAttributes.color(code) case final c?)
                                Padding(
                                  padding: const EdgeInsetsDirectional.only(
                                    start: ClosetimoSpacing.space2,
                                  ),
                                  child: ExcludeSemantics(
                                    child: ColorDot(color: Color(c.argb)),
                                  ),
                                ),
                          ],
                        ),
                        const SizedBox(height: ClosetimoSpacing.space10),
                        // #19 — 큰 글꼴에서 "마지막 세/탁"처럼 단어 중간에서 줄바꿈하지 않도록
                        // 한 줄을 유지하고 공간이 모자라면 글자를 줄인다.
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _MetaLabel(context.l10n.wearCount),
                            const SizedBox(width: ClosetimoSpacing.space4),
                            _MetaLabel(context.l10n.lastWashed, alignEnd: true),
                          ],
                        ),
                        const SizedBox(height: ClosetimoSpacing.space2),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${item.wearSinceWash}/${item.washCycle}',
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: ClosetimoColors.ink,
                              ),
                            ),
                            Text(
                              item.lastWashedAt == null
                                  ? '—'
                                  : formatMonthDay(
                                      item.lastWashedAt!,
                                      context.l10n,
                                    ),
                              style: const TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: ClosetimoColors.ink,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            PositionedDirectional(
              top: ClosetimoSpacing.space4,
              end: ClosetimoSpacing.space4,
              child: selecting
                  ? IgnorePointer(child: _SelectionMark(selected: selected))
                  : _QuickActionMenu(item: item),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaLabel extends StatelessWidget {
  const _MetaLabel(this.text, {this.alignEnd = false});

  final String text;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: alignEnd
            ? AlignmentDirectional.centerEnd
            : AlignmentDirectional.centerStart,
        child: Text(
          text,
          maxLines: 1,
          softWrap: false,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 10,
            color: ClosetimoColors.muted,
          ),
        ),
      ),
    );
  }
}

/// 다중 선택 모드에서 타일 우상단에 선택 여부를 보여준다.
class _SelectionMark extends StatelessWidget {
  const _SelectionMark({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    return ExcludeSemantics(
      child: Padding(
        padding: const EdgeInsets.all(ClosetimoSpacing.space8),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: selected
                ? ClosetimoColors.primary
                : surfaces.containerLowest,
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: const EdgeInsets.all(ClosetimoSpacing.space2),
            child: Icon(
              selected ? Icons.check_rounded : Icons.circle_outlined,
              size: 20,
              color: selected
                  ? ClosetimoColors.onPrimary
                  : ClosetimoColors.muted,
            ),
          ),
        ),
      ),
    );
  }
}

/// 상세를 열지 않고 실행하는 빠른 동작(FR-008a).
class _QuickActionMenu extends ConsumerWidget {
  const _QuickActionMenu({required this.item});

  final Item item;

  // #48 FR-030 — 실패하면 오류 토스트. 메뉴는 실행 중 다시 열 수 없어 재진입 가드는 두지 않는다.
  Future<void> _run(BuildContext context, WidgetRef ref, _QuickAction action) {
    switch (action) {
      case _QuickAction.recordWear:
        final l10n = context.l10n;
        return runWithFailureToast(context, () async {
          // 기록하면 정렬·필터로 타일이 사라질 수 있어 토스트 자리를 먼저 잡아 둔다.
          final overlay = Overlay.maybeOf(context, rootOverlay: true);
          final events = ref.read(eventRepositoryProvider);
          // 메모 없이 기록한다. 메모는 상세 타임라인에서 사후 편집(FR-010a).
          final eventId = await events.recordWear(item.id);
          if (overlay == null) return;
          // FR-010e — 직후 실행 취소.
          showClosetimoToastOn(
            overlay,
            l10n.todayWearLogged,
            actionLabel: eventId == null ? null : l10n.undo,
            onAction: eventId == null
                ? null
                : () => _undoWear(overlay, l10n, events, eventId),
          );
        }, failureMessage: context.l10n.logWearFailed);
      case _QuickAction.toggleLaundry:
        final wasIn = item.inLaundry;
        return runWithFailureToast(context, () async {
          await ref.read(laundryRepositoryProvider).toggle(item.id);
          if (!context.mounted) return;
          showClosetimoToast(
            context,
            wasIn ? context.l10n.removedFromBasket : context.l10n.addedToBasket,
          );
        }, failureMessage: context.l10n.changeBasketFailed);
    }
  }

  Future<void> _undoWear(
    OverlayState overlay,
    AppLocalizations l10n,
    EventRepository events,
    int eventId,
  ) async {
    try {
      await events.deleteWearEvents([eventId]);
      showClosetimoToastOn(overlay, l10n.wearLogUndone);
    } catch (e) {
      debugPrint('Failed to undo wear event $eventId: $e');
      showClosetimoToastOn(overlay, l10n.undoWearFailed, isError: true);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    return Material(
      color: surfaces.containerLowest,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: PopupMenuButton<_QuickAction>(
        tooltip: context.l10n.quickActionsLabel(item.name),
        useRootNavigator: true,
        icon: const Icon(
          Icons.more_vert_rounded,
          size: 20,
          color: ClosetimoColors.ink,
        ),
        color: surfaces.containerLowest,
        onSelected: (a) => _run(context, ref, a),
        itemBuilder: (_) => [
          PopupMenuItem(
            value: _QuickAction.recordWear,
            child: Text(context.l10n.logWearShort),
          ),
          PopupMenuItem(
            value: _QuickAction.toggleLaundry,
            child: Text(
              item.inLaundry
                  ? context.l10n.removeFromBasket
                  : context.l10n.addToBasket,
            ),
          ),
        ],
      ),
    );
  }
}
