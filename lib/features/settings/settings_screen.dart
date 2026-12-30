// US5 T074 — 설정 탭.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';

import '../../app/theme/tokens.dart';
import '../../core/utils/clock.dart';
import '../../core/widgets/async_state_view.dart';
import '../../core/vision/native_vision.dart';
import '../../core/widgets/top_bar.dart';
import '../../data/providers/app_providers.dart';
import 'backup/backup_flow.dart';
import 'link_opener.dart';
import 'widgets/preference_row.dart';
import 'widgets/profile_card.dart';
import 'widgets/reminder_section.dart';
import 'widgets/settings_section.dart';
import '../../l10n/l10n.dart';

/// 개인정보처리방침을 OS 브라우저로 연다. 열지 못하면(오프라인·브라우저 없음 등)
/// 스낵바로 알린다.
Future<void> _openPrivacyPolicy(BuildContext context, WidgetRef ref) async {
  final messenger = ScaffoldMessenger.of(context);
  final failure = context.l10n.browserOpenFailed;
  final opened = await ref.read(linkOpenerProvider).open(privacyPolicyUri);
  if (!opened) {
    messenger.showSnackBar(SnackBar(content: Text(failure)));
  }
}

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefsAsync = ref.watch(preferencesStreamProvider);
    final clock = ref.watch(clockProvider);

    return prefsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator.adaptive()),
      // #48 FR-029 — 실패 원인 대신 복구 경로(다시 시도)를 보인다.
      error: (e, _) {
        debugPrint('Failed to load preferences: $e');
        return Center(
          child: AsyncErrorView(
            message: context.l10n.settingsLoadFailed,
            onRetry: () => ref.invalidate(preferencesStreamProvider),
          ),
        );
      },
      data: (prefs) {
        final months = _monthsBetween(
          prefs.firstLaunchedAt ?? clock.now(),
          clock.now(),
        );
        return Column(
          children: [
            const TopBar(),
            Expanded(
              child: SingleChildScrollView(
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
                      context.l10n.settingsTitle,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        color: ClosetimoColors.ink,
                      ),
                    ),
                    const SizedBox(height: ClosetimoSpacing.xs),
                    Text(
                      context.l10n.settingsIntro,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 14,
                        color: ClosetimoColors.muted,
                      ),
                    ),
                    const SizedBox(height: ClosetimoSpacing.space28),
                    ProfileCard(monthsTogether: months),
                    const SizedBox(height: ClosetimoSpacing.space28),
                    // 006 — 기기 안에서 예약하는 알림.
                    ReminderSection(prefs: prefs),
                    const SizedBox(height: ClosetimoSpacing.space28),
                    // #44 — 보관한 옷 확인·복원 진입점. #46 — 태그 관리.
                    SettingsSection(
                      title: context.l10n.manageItemsSection,
                      rows: [
                        PreferenceRow(
                          label: context.l10n.archiveTitle,
                          onTap: () => context.pushNamed(Routes.archive),
                        ),
                        // #46 — 태그 이름 변경·병합·삭제.
                        PreferenceRow(
                          label: context.l10n.manageTags,
                          onTap: () => context.pushNamed(Routes.tags),
                        ),
                      ],
                    ),
                    const SizedBox(height: ClosetimoSpacing.space28),
                    // 005 FR-513·515 — 기기 안에서만 하는 사진 분석 설정.
                    const _PhotoAnalysisSection(),
                    const SizedBox(height: ClosetimoSpacing.space28),
                    // #40 — 사용자 실행형 백업·복원. 저장 위치는 OS 공유 시트·
                    // 문서 선택기에서 사용자가 고른다.
                    SettingsSection(
                      title: context.l10n.dataSection,
                      caption: context.l10n.dataSectionCaption,
                      rows: [
                        PreferenceRow(
                          label: context.l10n.backupData,
                          onTap: () => runBackup(context, ref),
                        ),
                        PreferenceRow(
                          label: context.l10n.restoreFromBackup,
                          onTap: () => runRestore(context, ref),
                        ),
                      ],
                    ),
                    const SizedBox(height: ClosetimoSpacing.space28),
                    SettingsSection(
                      title: context.l10n.otherSection,
                      rows: [
                        PreferenceRow(
                          label: context.l10n.privacyPolicy,
                          onTap: () => _openPrivacyPolicy(context, ref),
                        ),
                        PreferenceRow(
                          label: context.l10n.appInfo,
                          textValue: 'v1.0.1',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  static int _monthsBetween(DateTime start, DateTime now) {
    return (now.year - start.year) * 12 + (now.month - start.month);
  }
}

/// 005 — 사진 분석 설정. 이 기기가 지원하는 기능만 보인다(미지원 플랫폼은 색상 추천 안내만).
class _PhotoAnalysisSection extends ConsumerWidget {
  const _PhotoAnalysisSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final caps =
        ref.watch(visionCapabilitiesProvider).valueOrNull ??
        VisionCapabilities.none;
    final prefs = ref.watch(preferencesStreamProvider).valueOrNull;
    final repo = ref.read(preferencesRepositoryProvider);
    if (prefs == null) return const SizedBox.shrink();
    // 005 — 기기 내 AI를 켜면 모델을 미리 깨우고, 준비 중이면 내려받기를 시작한다.
    Future<void> setAi(bool on) async {
      await repo.setOnDeviceAi(on);
      if (on) {
        await ref.read(attributeSuggesterProvider).prewarm(useOnDeviceAi: true);
      }
    }

    // Android ML Kit은 기능 진단 정보를 Google에 보낸다(헌법 III 예외, 사용자 승인 2026-11-02).
    final android = defaultTargetPlatform == TargetPlatform.android;
    return SettingsSection(
      title: context.l10n.photoAnalysisSection,
      caption: android
          ? context.l10n.photoAnalysisCaptionAndroid
          : context.l10n.photoAnalysisCaption,
      rows: [
        PreferenceRow(
          label: context.l10n.suggestPhotoColors,
          textValue: context.l10n.alwaysOn,
        ),
        if (caps.backgroundRemoval)
          PreferenceRow(
            label: context.l10n.autoRemoveBackground,
            toggleValue: prefs.removeBackground,
            onToggle: repo.setRemoveBackground,
          ),
        switch (caps.onDeviceAi) {
          OnDeviceAiStatus.available => PreferenceRow(
            label: context.l10n.onDeviceAi,
            toggleValue: prefs.onDeviceAi,
            onToggle: setAi,
          ),
          // 모델을 내려받는 중이거나 받을 수 있다. 켜 두면 준비되는 대로 쓴다.
          OnDeviceAiStatus.notReady => PreferenceRow(
            label: context.l10n.onDeviceAiPreparing,
            toggleValue: prefs.onDeviceAi,
            onToggle: setAi,
          ),
          OnDeviceAiStatus.notEnabled => PreferenceRow(
            label: context.l10n.onDeviceAi,
            textValue: context.l10n.onDeviceAiNeedsAppleIntelligence,
          ),
          OnDeviceAiStatus.unsupported => null,
        },
      ].nonNulls.toList(),
    );
  }
}
