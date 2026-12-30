// #46 — 태그 관리. 태그 이름 변경(같은 이름이 있으면 병합)과 삭제.
// 진입: 설정 > 옷 관리 > 태그 관리 (contracts/routes.md `/tags`).
// 태그를 지우거나 합쳐도 옷과 착용·세탁 기록은 그대로 남는다.
// #48 FR-029·030 — 읽기 실패·재시도, 변경 중 중복 입력 차단·실패 안내.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_theme.dart';
import '../../app/theme/tokens.dart';
import '../../core/widgets/action_guard.dart';
import '../../core/widgets/async_state_view.dart';
import '../../core/widgets/toast.dart';
import '../../core/widgets/top_bar.dart';
import '../../data/models/item_tags.dart';
import '../../data/providers/app_providers.dart';
import '../../l10n/l10n.dart';

class TagManageScreen extends ConsumerStatefulWidget {
  const TagManageScreen({super.key});

  @override
  ConsumerState<TagManageScreen> createState() => _TagManageScreenState();
}

class _TagManageScreenState extends ConsumerState<TagManageScreen>
    with ActionGuardMixin {
  Future<void> _rename(
    BuildContext context,
    WidgetRef ref,
    TagUsage usage,
    List<TagUsage> all,
  ) async {
    final raw = await showDialog<String>(
      context: context,
      builder: (_) => _RenameDialog(initial: usage.name),
    );
    if (raw == null || !context.mounted) return;
    final target = normalizeTag(raw);
    if (target == null || target == usage.name) return;
    // 같은 이름(대소문자 무시)의 다른 태그가 있으면 병합임을 확인받는다.
    final existing = all
        .where(
          (u) =>
              u.name != usage.name &&
              u.name.toLowerCase() == target.toLowerCase(),
        )
        .firstOrNull;
    if (existing != null) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(ctx.l10n.mergeTagsTitle),
          content: Text(
            ctx.l10n.mergeTagsBody(
              usage.name,
              usage.itemCount,
              existing.name,
              existing.itemCount,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(ctx.l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(ctx.l10n.merge),
            ),
          ],
        ),
      );
      if (ok != true || !context.mounted) return;
    }
    final to = existing?.name ?? target;
    final ok = await runGuarded(
      () => ref.read(tagRepositoryProvider).renameTag(usage.name, to),
      failureMessage: context.l10n.changeTagFailed,
    );
    if (!ok || !context.mounted) return;
    showClosetimoToast(
      context,
      existing != null
          ? context.l10n.tagMerged(to)
          : context.l10n.tagRenamed(to),
    );
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    TagUsage usage,
  ) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.deleteTagTitle(usage.name)),
        content: Text(ctx.l10n.deleteTagBody(usage.itemCount)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(ctx.l10n.deleteTagConfirm),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    final done = await runGuarded(
      () => ref.read(tagRepositoryProvider).deleteTag(usage.name),
      failureMessage: context.l10n.deleteTagFailed,
    );
    if (!done || !context.mounted) return;
    showClosetimoToast(context, context.l10n.tagDeleted(usage.name));
  }

  @override
  Widget build(BuildContext context) {
    final usages = ref.watch(tagUsageProvider);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TopBar(
              subtitle: context.l10n.manageTags,
              onBack: () => context.pop(),
            ),
            if (actionBusy) const LinearProgressIndicator(),
            Expanded(
              child: usages.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator.adaptive()),
                error: (e, _) {
                  debugPrint('Failed to load tag usages: $e');
                  return AsyncErrorView(
                    message: context.l10n.tagsLoadFailed,
                    onRetry: () => ref.invalidate(tagUsageProvider),
                  );
                },
                data: (all) => ListView(
                  padding: const EdgeInsets.fromLTRB(
                    ClosetimoSpacing.lg,
                    ClosetimoSpacing.md,
                    ClosetimoSpacing.lg,
                    ClosetimoSpacing.space76,
                  ),
                  children: [
                    Text(
                      context.l10n.tagManageIntro,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 13,
                        color: ClosetimoColors.muted,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: ClosetimoSpacing.xl),
                    if (all.isEmpty)
                      Padding(
                        padding: const EdgeInsets.only(
                          top: ClosetimoSpacing.space40,
                        ),
                        child: Center(
                          child: Text(
                            context.l10n.tagsEmpty,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontSize: 14,
                              color: ClosetimoColors.muted,
                              height: 1.5,
                            ),
                          ),
                        ),
                      )
                    else
                      for (final u in all) ...[
                        _TagRow(
                          key: ValueKey('tag-${u.name}'),
                          usage: u,
                          onRename: actionBusy
                              ? null
                              : () => _rename(context, ref, u, all),
                          onDelete: actionBusy
                              ? null
                              : () => _delete(context, ref, u),
                        ),
                        const SizedBox(height: ClosetimoSpacing.sm),
                      ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TagRow extends StatelessWidget {
  const _TagRow({
    required this.usage,
    required this.onRename,
    required this.onDelete,
    super.key,
  });

  final TagUsage usage;

  /// 다른 변경이 진행 중이면 null(비활성).
  final VoidCallback? onRename;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    return Material(
      color: surfaces.containerLow,
      borderRadius: BorderRadius.circular(ClosetimoRadius.md),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(
          start: ClosetimoSpacing.space18,
          end: ClosetimoSpacing.xs,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                usage.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: ClosetimoColors.ink,
                ),
              ),
            ),
            Text(
              context.l10n.itemCount(usage.itemCount),
              style: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                color: ClosetimoColors.muted,
              ),
            ),
            IconButton(
              tooltip: context.l10n.renameTagLabel(usage.name),
              onPressed: onRename,
              icon: const Icon(Icons.edit_outlined, color: ClosetimoColors.ink),
            ),
            IconButton(
              tooltip: context.l10n.deleteTagLabel(usage.name),
              onPressed: onDelete,
              icon: const Icon(
                Icons.delete_outline_rounded,
                color: ClosetimoColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RenameDialog extends StatefulWidget {
  const _RenameDialog({required this.initial});

  final String initial;

  @override
  State<_RenameDialog> createState() => _RenameDialogState();
}

class _RenameDialogState extends State<_RenameDialog> {
  late final TextEditingController _ctl = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.l10n.renameTagTitle),
      content: TextField(
        controller: _ctl,
        autofocus: true,
        maxLength: maxTagLength,
        decoration: InputDecoration(hintText: context.l10n.newName),
        onSubmitted: (v) => Navigator.pop(context, v),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.l10n.cancel),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _ctl,
          builder: (context, value, _) => TextButton(
            onPressed: normalizeTag(value.text) == null
                ? null
                : () => Navigator.pop(context, _ctl.text),
            child: Text(context.l10n.change),
          ),
        ),
      ],
    );
  }
}
