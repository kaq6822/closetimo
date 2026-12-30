// #46 — 옷장 다중 선택 '태그' 액션. 선택한 여러 옷에 태그를 한 번에 붙이거나 뗀다.
// 선택 바(SelectionActionBar)에 액션만 추가하는 형태로 옷장 화면과 분리한다.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_theme.dart';
import '../../../app/theme/tokens.dart';
import '../../../core/widgets/chip_filter.dart';
import '../../../core/widgets/toast.dart';
import '../../../data/models/item.dart';
import '../../../data/models/item_tags.dart';
import '../../../data/providers/app_providers.dart';
import 'item_selection.dart';
import 'selection_action_bar.dart';
import '../../../l10n/l10n.dart';

/// 일괄 태그 편집 1회의 결정. [tags]를 모두 붙이거나([remove] false) 뗀다.
@immutable
class BulkTagCommand {
  const BulkTagCommand.add(this.tags) : remove = false;
  BulkTagCommand.remove(String tag) : tags = [tag], remove = true;

  final List<String> tags;
  final bool remove;
}

/// 선택 바에 넣을 '태그' 액션. [selected]는 탭 시점에 현재 선택된 옷(보이는 목록 기준)을 돌려준다.
SelectionAction bulkTagAction(
  BuildContext context,
  WidgetRef ref, {
  required List<Item> Function() selected,
}) {
  return SelectionAction(
    label: context.l10n.tagLabel,
    icon: Icons.sell_outlined,
    // 탭하는 시점의 목록으로 계산한다(선택 바 빌드 이후 옷이 바뀌었을 수 있다).
    onPressed: () => _run(context, ref, selected()),
  );
}

Future<void> _run(
  BuildContext context,
  WidgetRef ref,
  List<Item> selected,
) async {
  if (selected.isEmpty) return;
  final usages = ref.read(tagUsageProvider).valueOrNull ?? const <TagUsage>[];
  final command = await showModalBottomSheet<BulkTagCommand>(
    context: context,
    // 하단 탭까지 덮어 시트를 둔 채 탭이 바뀌지 않게 한다.
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => SafeArea(
      top: false,
      child: BulkTagSheet(
        selected: selected,
        suggestions: [for (final u in usages) u.name],
      ),
    ),
  );
  if (command == null || !context.mounted) return;
  final repo = ref.read(tagRepositoryProvider);
  final ids = {for (final i in selected) i.id};
  int changed;
  try {
    // 여러 태그도 한 트랜잭션으로 적용해 일부만 저장되지 않게 하고, 바뀐 옷 수를 옷 단위로 센다.
    changed = command.remove
        ? await repo.removeTags(ids, command.tags)
        : await repo.addTags(ids, command.tags);
  } catch (e, st) {
    debugPrint('Failed to apply bulk tag edit: $e\n$st');
    if (context.mounted) {
      showClosetimoToast(context, context.l10n.changeTagFailed, isError: true);
    }
    return;
  }
  if (!context.mounted) return;
  ref.read(wardrobeSelectionProvider.notifier).exit();
  final label = command.tags.map((t) => "'$t'").join(', ');
  showClosetimoToast(
    context,
    changed == 0
        ? (command.remove
              ? context.l10n.noTagToRemove
              : context.l10n.tagAlreadyAttached)
        : command.remove
        ? context.l10n.tagRemovedFromItems(changed, label)
        : context.l10n.tagAddedToItems(changed, label),
  );
}

/// 일괄 태그 편집 시트. 새 태그 입력·이미 쓴 태그 붙이기·선택한 옷의 태그 떼기를
/// 한 화면에 둔다. 한 번 고르면 바로 닫고 [BulkTagCommand]를 돌려준다.
class BulkTagSheet extends StatefulWidget {
  const BulkTagSheet({
    required this.selected,
    required this.suggestions,
    super.key,
  });

  final List<Item> selected;

  /// 이미 쓴 태그(많이 쓴 순).
  final List<String> suggestions;

  @override
  State<BulkTagSheet> createState() => _BulkTagSheetState();
}

class _BulkTagSheetState extends State<BulkTagSheet> {
  final TextEditingController _ctl = TextEditingController();

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  void _submitText() {
    final tags = parseTagInput(_ctl.text);
    if (tags.isEmpty) return;
    Navigator.pop(context, BulkTagCommand.add(tags));
  }

  @override
  Widget build(BuildContext context) {
    final surfaces = Theme.of(context).extension<ClosetimoSurfaces>()!;
    final n = widget.selected.length;
    // 선택한 옷에 붙은 태그와 그 태그가 붙은 옷 수.
    final present = <String, int>{};
    for (final item in widget.selected) {
      for (final t in item.tags) {
        present[t] = (present[t] ?? 0) + 1;
      }
    }
    final addable = [
      for (final s in widget.suggestions)
        if ((present[s] ?? 0) < n) s,
    ];
    const caption = TextStyle(
      fontFamily: 'Manrope',
      fontSize: 12,
      color: ClosetimoColors.muted,
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(
        ClosetimoSpacing.lg,
        ClosetimoSpacing.md,
        ClosetimoSpacing.lg,
        ClosetimoSpacing.lg + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.l10n.editTagsForSelected(n),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: ClosetimoSpacing.md),
            Semantics(
              label: context.l10n.tagsToAdd,
              child: TextField(
                controller: _ctl,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submitText(),
                decoration: InputDecoration(
                  hintText: context.l10n.newTagHint,
                  filled: true,
                  fillColor: surfaces.containerLow,
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(ClosetimoRadius.lg),
                    borderSide: BorderSide.none,
                  ),
                  suffixIcon: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _ctl,
                    builder: (context, v, _) => TextButton(
                      onPressed: parseTagInput(v.text).isEmpty
                          ? null
                          : _submitText,
                      child: Text(context.l10n.attach),
                    ),
                  ),
                ),
              ),
            ),
            if (addable.isNotEmpty) ...[
              const SizedBox(height: ClosetimoSpacing.md),
              Text(context.l10n.attachExistingTags, style: caption),
              const SizedBox(height: ClosetimoSpacing.sm),
              Wrap(
                spacing: ClosetimoSpacing.sm,
                runSpacing: ClosetimoSpacing.sm,
                children: [
                  for (final s in addable)
                    Semantics(
                      label: context.l10n.attachTagLabel(s),
                      excludeSemantics: true,
                      button: true,
                      child: ChipFilter(
                        label: '+ $s',
                        active: false,
                        onTap: () =>
                            Navigator.pop(context, BulkTagCommand.add([s])),
                      ),
                    ),
                ],
              ),
            ],
            if (present.isNotEmpty) ...[
              const SizedBox(height: ClosetimoSpacing.md),
              Text(context.l10n.detachFromSelected, style: caption),
              const SizedBox(height: ClosetimoSpacing.sm),
              Wrap(
                spacing: ClosetimoSpacing.sm,
                runSpacing: ClosetimoSpacing.sm,
                children: [
                  for (final e in present.entries)
                    Semantics(
                      label: context.l10n.detachTagLabel(e.key, e.value),
                      excludeSemantics: true,
                      button: true,
                      child: ChipFilter(
                        label: '${e.key} ✕ ${e.value}',
                        active: true,
                        onTap: () => Navigator.pop(
                          context,
                          BulkTagCommand.remove(e.key),
                        ),
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: ClosetimoSpacing.md),
            Text(context.l10n.detachTagHint, style: caption),
          ],
        ),
      ),
    );
  }
}
