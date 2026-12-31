// US4 T060 — 세탁 바구니 화면.
// #48 FR-029·030 — 로딩·읽기 실패 구분, 세탁 완료 처리 중복 입력 차단·실패 안내.
// 005 FR-512 — 세탁 그룹(손세탁·드라이 / 데님 / 흰옷·밝은색 / 어두운색 / 색상 미지정)으로
// 나눠 보여 주고 그룹 단위로 고른다. 그룹이 하나뿐이면 나누지 않는다.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../app/theme/tokens.dart';
import '../../core/widgets/action_guard.dart';
import '../../core/widgets/async_state_view.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/toast.dart';
import '../../core/widgets/top_bar.dart';
import '../../data/models/item.dart';
import '../../data/providers/app_providers.dart';
import 'laundry_selection_provider.dart';
import 'widgets/basket_list.dart';
import '../../l10n/l10n.dart';

class LaundryScreen extends ConsumerStatefulWidget {
  const LaundryScreen({super.key});

  @override
  ConsumerState<LaundryScreen> createState() => _LaundryScreenState();
}

class _LaundryScreenState extends ConsumerState<LaundryScreen>
    with ActionGuardMixin {
  /// 선택 항목을 세탁 완료 처리한다. 실패하면 선택을 유지한다.
  Future<void> _completeWash(Set<int> selection) => runGuarded(() async {
    final done = await ref
        .read(laundryRepositoryProvider)
        .completeWashFor(selection.toList());
    if (!mounted) return;
    ref.read(laundrySelectionProvider.notifier).clear();
    if (done > 0) showClosetimoToast(context, context.l10n.washedItems(done));
  }, failureMessage: context.l10n.washFailed);

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(laundryRepositoryProvider);
    final rawSelection = ref.watch(laundrySelectionProvider);
    final selectionCtl = ref.read(laundrySelectionProvider.notifier);

    return Column(
      children: [
        TopBar(
          rightSlot: TopBarPlusAction(
            onTap: () => context.pushNamed(Routes.addItem),
          ),
        ),
        Expanded(
          child: StreamStateBuilder<List<Item>>(
            stream: repo.watchBasket,
            streamKey: repo,
            errorMessage: context.l10n.laundryLoadFailed,
            builder: (ctx, items) {
              // 제외·삭제·외부 완료로 사라진 항목은 선택에서 제거한다.
              final basketIds = items.map((i) => i.id).toSet();
              final selection = rawSelection.where(basketIds.contains).toSet();
              if (selection.length != rawSelection.length) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  selectionCtl.retainOnly(basketIds);
                });
              }
              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  ClosetimoSpacing.lg,
                  ClosetimoSpacing.md,
                  ClosetimoSpacing.lg,
                  ClosetimoSpacing.space76,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      context.l10n.laundryBasket,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(height: ClosetimoSpacing.sm),
                    Text(
                      context.l10n.laundryIntro,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 14,
                        color: ClosetimoColors.muted,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: ClosetimoSpacing.xl),
                    PrimaryButton(
                      label: actionBusy
                          ? context.l10n.washing
                          : context.l10n.markSelectedWashed,
                      leading: const Icon(Icons.check_rounded),
                      busy: actionBusy,
                      onPressed: selection.isEmpty
                          ? null
                          : () => _completeWash(selection),
                    ),
                    const SizedBox(height: ClosetimoSpacing.xl),
                    BasketList(
                      items: items,
                      selection: selection,
                      onToggle: selectionCtl.toggle,
                      onToggleGroup: selectionCtl.toggleGroup,
                      onToggleAll: () => selection.length == items.length
                          ? selectionCtl.clear()
                          : selectionCtl.selectAll(items.map((i) => i.id)),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
