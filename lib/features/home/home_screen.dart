// US5 T071 — 홈 대시보드.
// #48 FR-029 — 통계 로딩·읽기 실패를 0점과 구분한다.
// 005 FR-507·508 — 매일 하는 일(오늘 입은 옷 기록·정리 대기·세탁)을 위에, 통계를 아래에 둔다.
// "최근 입은 옷"은 "오늘 입은 옷" 후보 순서(최근 입은 순)가 대신한다.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../app/theme/tokens.dart';
import '../../core/utils/clock.dart';
import '../../core/utils/greeting.dart';
import '../../core/widgets/async_state_view.dart';
import '../../core/widgets/top_bar.dart';
import '../../data/providers/app_providers.dart';
import '../../data/repositories/item_repository.dart';
import 'widgets/category_bento.dart';
import 'widgets/laundry_preview.dart';
import 'widgets/sort_pending_card.dart';
import 'widgets/stats_row.dart';
import 'widgets/today_wear_card.dart';
import '../../l10n/l10n.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.watch(itemRepositoryProvider);
    final greeting = greetingFor(ref.watch(clockProvider).now(), context.l10n);
    return Column(
      children: [
        TopBar(
          rightSlot: TopBarPlusAction(
            onTap: () => context.pushNamed(Routes.addItem),
          ),
        ),
        Expanded(
          child: StreamStateBuilder<WardrobeStats>(
            stream: repo.watchStats,
            streamKey: repo,
            errorMessage: context.l10n.homeLoadFailed,
            builder: (ctx, s) {
              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  ClosetimoSpacing.lg,
                  ClosetimoSpacing.lg,
                  ClosetimoSpacing.lg,
                  ClosetimoSpacing.space76,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      context.l10n.homeGreeting(greeting),
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 13,
                        color: ClosetimoColors.muted,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: ClosetimoSpacing.sm),
                    Text(
                      context.l10n.todaysWardrobe,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.6,
                        color: ClosetimoColors.ink,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: ClosetimoSpacing.lg),
                    const TodayWearCard(),
                    const SortPendingCard(),
                    const SizedBox(height: ClosetimoSpacing.xl),
                    const LaundryPreview(),
                    const SizedBox(height: ClosetimoSpacing.xxl),
                    StatsRow(stats: s),
                    const SizedBox(height: ClosetimoSpacing.xl),
                    CategoryBento(perBucket: s.perBucket),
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
