// data-model.md §3 UserPreferences (single-row 컬렉션). FR-022.

import 'package:isar_plus/isar_plus.dart';

part 'user_preferences.g.dart';

@collection
class UserPreferences {
  UserPreferences({
    this.notifWash = false,
    this.notifWeekly = false,
    this.notifUnworn = false,
    this.accent = 'sage',
    this.lastTab,
    this.firstLaunchedAt,
    this.removeBackground = true,
    this.onDeviceAi = false,
    // 생성 코드가 식을 그대로 옮기므로 상수 이름 대신 값을 쓴다(= [defaultNotifMinutes]).
    this.notifMinutes = 1200,
  });

  factory UserPreferences.defaults() => UserPreferences();

  /// 단일 행 보장을 위한 고정 ID.
  static const int singletonId = 0;

  /// 알림 시간 기본값: 오후 8시(006 FR-604).
  static const int defaultNotifMinutes = 20 * 60;

  int id = singletonId;

  // 알림 켜짐 여부. 권한을 받아야 보낼 수 있으므로 기본값은 모두 꺼짐이다(006).
  bool notifWash;
  bool notifWeekly;
  bool notifUnworn;
  String accent;
  String? lastTab;

  /// 설정 화면 "2025.04부터 함께한 지 N개월" 계산 기준.
  DateTime? firstLaunchedAt;

  // ── 005 사진 분석 설정. 필드가 없는 구 데이터는 constructor 기본값으로 읽힌다. ──

  /// iOS 17+ 사진 배경 자동 제거(FR-513). 기본 켜짐.
  bool removeBackground;

  /// iOS 27 기기 내 AI 분석(FR-515). 기본 꺼짐이며 지원 기기에서만 노출한다.
  bool onDeviceAi;

  // ── 006 로컬 알림 ──

  /// 알림 시간(자정부터의 분, 0~1439). 세 알림이 함께 쓴다(FR-604).
  int notifMinutes;
}
