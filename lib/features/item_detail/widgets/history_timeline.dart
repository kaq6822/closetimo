// US3 T052 — 착용·세탁 이벤트 타임라인.
//
// US3 T054(c·d): wear 이벤트 항목은 long-press 시 액션 시트로 "메모 편집"/
// "기록 삭제" 메뉴를 노출해 onEdit/onDelete 콜백을 호출한다(FR-010a·FR-010b).
// wash 이벤트는 본 릴리스에서 사후 변경을 지원하지 않으므로 long-press가 비활성.
// #39 — "날짜 수정"(FR-010c) 메뉴를 더하고, 길게 누르기를 모르는 사용자·스크린리더를
// 위해 wear 항목 오른쪽에 "기록 관리" 버튼으로도 같은 메뉴를 연다.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/theme/tokens.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/async_state_view.dart';
import '../../../data/models/wear_event.dart';
import '../../../data/providers/app_providers.dart';
import '../../../l10n/l10n.dart';

class HistoryTimeline extends ConsumerWidget {
  const HistoryTimeline({
    required this.itemId,
    this.onEdit,
    this.onEditDate,
    this.onDelete,
    super.key,
  });

  final int itemId;
  final void Function(WearEvent event)? onEdit;
  final void Function(WearEvent event)? onEditDate;
  final void Function(WearEvent event)? onDelete;

  bool get _hasActions =>
      onEdit != null || onEditDate != null || onDelete != null;

  Future<void> _showActions(BuildContext context, WearEvent e) async {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: surfaces.containerLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ClosetimoRadius.xl),
        ),
      ),
      builder: (ctx) => SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: ClosetimoSpacing.sm),
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: surfaces.containerHigh,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: ClosetimoSpacing.sm),
            if (onEdit != null)
              ListTile(
                leading: const Icon(
                  Icons.edit_outlined,
                  color: ClosetimoColors.ink,
                ),
                title: Text(
                  ctx.l10n.editNote,
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 15,
                    color: ClosetimoColors.ink,
                  ),
                ),
                onTap: () {
                  Navigator.of(ctx).pop();
                  onEdit?.call(e);
                },
              ),
            if (onEditDate != null)
              ListTile(
                leading: const Icon(
                  Icons.event_outlined,
                  color: ClosetimoColors.ink,
                ),
                title: Text(
                  ctx.l10n.editDate,
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 15,
                    color: ClosetimoColors.ink,
                  ),
                ),
                onTap: () {
                  Navigator.of(ctx).pop();
                  onEditDate?.call(e);
                },
              ),
            if (onDelete != null)
              ListTile(
                leading: const Icon(
                  Icons.delete_outline,
                  color: ClosetimoColors.error,
                ),
                title: Text(
                  ctx.l10n.deleteLog,
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 15,
                    color: ClosetimoColors.error,
                  ),
                ),
                onTap: () {
                  Navigator.of(ctx).pop();
                  onDelete?.call(e);
                },
              ),
            const SizedBox(height: ClosetimoSpacing.sm),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(eventRepositoryProvider);
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    // #48 FR-029 — 로딩·읽기 실패를 "기록 없음"과 구분한다.
    return StreamStateBuilder<List<WearEvent>>(
      stream: () => repo.watchForItem(itemId),
      streamKey: (repo, itemId),
      errorMessage: context.l10n.historyLoadFailed,
      builder: (ctx, events) {
        if (events.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              vertical: ClosetimoSpacing.space24,
            ),
            child: Text(
              context.l10n.historyEmpty,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 13,
                color: ClosetimoColors.muted,
              ),
            ),
          );
        }
        return Padding(
          padding: const EdgeInsetsDirectional.only(
            start: ClosetimoSpacing.space42,
          ),
          child: Stack(
            // 세로선(left: -27)과 이벤트 아이콘(left: -42)이 음수 좌표에
            // 그려지므로 기본 Clip.hardEdge를 끄지 않으면 모두 잘려 보인다.
            clipBehavior: Clip.none,
            children: [
              PositionedDirectional(
                start: -27,
                top: 12,
                bottom: 12,
                child: Container(width: 2, color: surfaces.containerHigh),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final e in events)
                    Padding(
                      padding: const EdgeInsets.only(
                        bottom: ClosetimoSpacing.space22,
                      ),
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onLongPress: e.kind == EventKind.wear && _hasActions
                            ? () => _showActions(context, e)
                            : null,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            PositionedDirectional(
                              start: -42,
                              top: 0,
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: e.kind == EventKind.wash
                                      ? surfaces.bgMint
                                      : surfaces.container,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  e.kind == EventKind.wash
                                      ? Icons.opacity_rounded
                                      : Icons.checkroom_rounded,
                                  size: 14,
                                  color: ClosetimoColors.primary,
                                ),
                              ),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        formatMonthDay(
                                          e.occurredAt,
                                          context.l10n,
                                        ),
                                        style: const TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 11,
                                          letterSpacing: 2,
                                          color: ClosetimoColors.muted,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: ClosetimoSpacing.space2,
                                      ),
                                      Text(
                                        e.kind == EventKind.wash
                                            ? context.l10n.eventWashed
                                            : context.l10n.wearLog,
                                        style: const TextStyle(
                                          fontFamily: 'Manrope',
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                          color: ClosetimoColors.ink,
                                        ),
                                      ),
                                      if (e.note != null &&
                                          e.note!.isNotEmpty) ...[
                                        const SizedBox(
                                          height: ClosetimoSpacing.space2,
                                        ),
                                        Text(
                                          e.note!,
                                          style: const TextStyle(
                                            fontFamily: 'Manrope',
                                            fontSize: 13,
                                            color: ClosetimoColors.muted,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                if (e.kind == EventKind.wear && _hasActions)
                                  IconButton(
                                    tooltip: context.l10n.manageLog,
                                    onPressed: () => _showActions(context, e),
                                    icon: const Icon(
                                      Icons.more_horiz_rounded,
                                      color: ClosetimoColors.muted,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
