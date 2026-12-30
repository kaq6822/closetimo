// #44 — 보관함. 보관한 옷을 확인하고 기록을 유지한 채 옷장으로 꺼낸다.
// 진입: 설정 > 옷 관리 > 보관함 (contracts/routes.md `/archive`).
// #48 FR-029·030 — 읽기 실패·재시도, 꺼내기 중복 입력 차단·실패 안내.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../app/theme/app_theme.dart';
import '../../app/theme/tokens.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/action_guard.dart';
import '../../core/widgets/async_state_view.dart';
import '../../core/widgets/press_overlay.dart';
import '../../core/widgets/toast.dart';
import '../../core/widgets/top_bar.dart';
import '../../core/widgets/item_photo.dart';
import '../../data/models/item.dart';
import '../../data/providers/app_providers.dart';
import '../../l10n/item_labels.dart';
import '../../l10n/l10n.dart';

class ArchiveScreen extends ConsumerStatefulWidget {
  const ArchiveScreen({super.key});

  @override
  ConsumerState<ArchiveScreen> createState() => _ArchiveScreenState();
}

class _ArchiveScreenState extends ConsumerState<ArchiveScreen>
    with ActionGuardMixin {
  Future<void> _restore(Item item) => runGuarded(() async {
    await ref.read(archiveRepositoryProvider).restore(item.id);
    if (!mounted) return;
    showClosetimoToast(context, context.l10n.itemUnarchived(item.name));
  }, failureMessage: context.l10n.unarchiveFailed);

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(archiveRepositoryProvider);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TopBar(
              subtitle: context.l10n.archiveTitle,
              onBack: () => context.pop(),
            ),
            if (actionBusy) const LinearProgressIndicator(),
            Expanded(
              child: StreamStateBuilder<List<Item>>(
                stream: repo.watchArchived,
                streamKey: repo,
                errorMessage: context.l10n.archiveLoadFailed,
                builder: (context, items) {
                  return ListView(
                    padding: const EdgeInsets.fromLTRB(
                      ClosetimoSpacing.lg,
                      ClosetimoSpacing.md,
                      ClosetimoSpacing.lg,
                      ClosetimoSpacing.space76,
                    ),
                    children: [
                      Text(
                        context.l10n.archiveIntro,
                        style: const TextStyle(
                          fontFamily: 'Manrope',
                          fontSize: 13,
                          color: ClosetimoColors.muted,
                        ),
                      ),
                      const SizedBox(height: ClosetimoSpacing.xl),
                      if (items.isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(
                            top: ClosetimoSpacing.space40,
                          ),
                          child: Center(
                            child: Text(
                              context.l10n.archiveEmpty,
                              style: const TextStyle(
                                fontFamily: 'Manrope',
                                fontSize: 14,
                                color: ClosetimoColors.muted,
                              ),
                            ),
                          ),
                        )
                      else
                        for (final item in items) ...[
                          _ArchivedTile(
                            key: ValueKey('archived-${item.id}'),
                            item: item,
                            onRestore: actionBusy ? null : () => _restore(item),
                          ),
                          const SizedBox(height: ClosetimoSpacing.space12),
                        ],
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArchivedTile extends ConsumerWidget {
  const _ArchivedTile({required this.item, required this.onRestore, super.key});

  final Item item;

  /// 다른 꺼내기가 진행 중이면 null(비활성).
  final VoidCallback? onRestore;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    final reason = item.archiveReason == ArchiveReason.unspecified
        ? null
        : item.archiveReason.labelOf(context.l10n);
    final meta = [
      ?reason,
      context.l10n.archivedOn(formatFullDate(item.archivedAt!, context.l10n)),
      context.l10n.totalWearsMeta(item.totalWears),
    ].join(' · ');
    return Container(
      padding: const EdgeInsets.all(ClosetimoSpacing.space14),
      decoration: BoxDecoration(
        color: surfaces.containerLowest,
        borderRadius: BorderRadius.circular(ClosetimoRadius.xl),
      ),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              container: true,
              button: true,
              label: context.l10n.archiveItemSemantics(
                item.name,
                item.category.labelOf(context.l10n),
                meta,
              ),
              excludeSemantics: true,
              onTap: () => _openDetail(context),
              child: PressOverlay(
                borderRadius: BorderRadius.circular(ClosetimoRadius.md),
                onTap: () => _openDetail(context),
                child: Row(
                  children: [
                    _Thumb(item: item),
                    const SizedBox(width: ClosetimoSpacing.space14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: ClosetimoColors.ink,
                            ),
                          ),
                          const SizedBox(height: ClosetimoSpacing.space4),
                          Text(
                            '${item.category.labelOf(context.l10n)} · $meta',
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 12,
                              color: ClosetimoColors.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: ClosetimoSpacing.space10),
          TextButton(
            onPressed: onRestore,
            child: Semantics(
              label: context.l10n.unarchiveItemLabel(item.name),
              excludeSemantics: true,
              child: Text(context.l10n.unarchiveShort),
            ),
          ),
        ],
      ),
    );
  }

  void _openDetail(BuildContext context) => context.pushNamed(
    Routes.itemDetail,
    pathParameters: {'id': '${item.id}'},
  );
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.item});

  final Item item;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(ClosetimoRadius.md),
      child: SizedBox.square(
        dimension: ClosetimoSize.tileThumbnail,
        child: ItemPhoto(
          imagePath: item.displayImagePath,
          cutout: item.showsCutout,
          originalPath: item.imagePath,
          fallback: Color(item.fallbackColor),
          cacheWidth: 256,
          cutoutPadding: ClosetimoSpacing.xs,
        ),
      ),
    );
  }
}
