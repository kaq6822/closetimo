// 006 — 데이터·설정·앱 상태가 바뀔 때 알림 예약을 맞추고, 누른 알림의 탭을 연다.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/notifications/reminder_notifier.dart';
import '../core/utils/clock.dart';
import '../core/widgets/bottom_nav.dart';
import '../data/models/item.dart';
import '../data/providers/app_providers.dart';
import '../data/reminders/reminder_planner.dart';
import '../l10n/l10n.dart';
import '../l10n/reminder_texts.dart';
import 'router.dart';

/// 알림을 눌렀을 때 여는 탭.
String reminderPath(ReminderKind kind) => switch (kind) {
  ReminderKind.laundry => BottomNavTab.laundry.path,
  ReminderKind.weekly => BottomNavTab.home.path,
  ReminderKind.unworn => BottomNavTab.wardrobe.path,
};

class ReminderSync extends ConsumerStatefulWidget {
  const ReminderSync({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<ReminderSync> createState() => _ReminderSyncState();
}

class _ReminderSyncState extends ConsumerState<ReminderSync>
    with WidgetsBindingObserver {
  late final ReminderNotifier _notifier = ref.read(reminderNotifierProvider);
  StreamSubscription<List<Item>>? _itemsSub;
  List<Item>? _items;
  bool _ready = false;
  bool _running = false;
  bool _again = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _itemsSub = ref.read(itemRepositoryProvider).watchAll().listen(
      (items) {
        _items = items;
        _sync();
      },
      onError: (Object error) =>
          debugPrint('Failed to watch items for reminders: $error'),
    );
    ref.listenManual(preferencesStreamProvider, (_, _) => _sync());
    _start();
  }

  /// 앱 언어. 바뀌면 이미 예약한 알림 문구도 새 언어로 다시 쓴다(007).
  late AppLocalizations _l10n;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _l10n = context.l10n;
    _sync();
  }

  Future<void> _start() async {
    try {
      await _notifier.initialize(onOpen: _open);
      _ready = true;
      final launched = await _notifier.launchKind();
      if (launched != null) _open(launched);
    } catch (error) {
      debugPrint('Failed to initialize reminders: $error');
    }
    await _sync();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    ref.invalidate(reminderPermissionProvider);
    _sync();
  }

  void _open(ReminderKind kind) {
    if (!mounted) return;
    final router = ref.read(goRouterProvider);
    // 등록·수정 화면의 입력 내용을 지키기 위해 위에 열린 화면이 있으면 그대로 둔다(FR-608).
    if (router.canPop()) return;
    router.go(reminderPath(kind));
  }

  /// 예약을 다시 계산한다. 실행 중에 또 불리면 끝난 뒤 최신 값으로 한 번 더 돈다.
  Future<void> _sync() async {
    if (!_ready) return;
    if (_running) {
      _again = true;
      return;
    }
    _running = true;
    do {
      _again = false;
      try {
        await _apply();
      } catch (error) {
        debugPrint('Failed to schedule reminders: $error');
      }
    } while (_again && mounted);
    _running = false;
  }

  Future<void> _apply() async {
    final allowed = await _notifier.hasPermission();
    if (!mounted) return;
    final prefs = ref.read(preferencesStreamProvider).valueOrNull;
    final items = _items;
    if (prefs == null || items == null) return;
    final now = ref.read(clockProvider).now();
    final enabled =
        allowed && (prefs.notifWash || prefs.notifWeekly || prefs.notifUnworn);
    if (!enabled) {
      await _notifier.replaceAll(
        const [],
        now: now,
        channel: reminderChannelOf(_l10n),
      );
      return;
    }
    final events = await ref
        .read(wearHistoryRepositoryProvider)
        .eventsSince(DateTime(now.year, now.month, now.day - 7));
    await _notifier.replaceAll(
      planReminders(
        prefs: prefs,
        items: items,
        events: events,
        now: now,
        texts: LocalizedReminderTexts(_l10n),
      ),
      now: now,
      channel: reminderChannelOf(_l10n),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _itemsSub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
