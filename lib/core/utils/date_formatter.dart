// research.md §9 날짜 포맷 규칙. 한국어는 고정 형식, 그 밖의 언어는 지역 관례를 따른다(007).
// • "오늘" / "어제" / "N일 전"  — 7일 이내
// • "M/d"                          — 8~30일
// • "yyyy.MM.dd"                   — 30일 초과 또는 정확 날짜 표기

import 'package:intl/intl.dart';

import '../../l10n/l10n.dart';

String formatRelative(
  DateTime when,
  AppLocalizations l, {
  required DateTime now,
}) {
  final delta = _daysBetween(when, now);
  if (delta < 0) return formatMonthDay(when, l); // 미래 시각
  if (delta == 0) return l.today;
  if (delta == 1) return l.yesterday;
  if (delta < 7) return l.daysAgo(delta);
  if (delta <= 30) return formatMonthDay(when, l);
  return formatFullDate(when, l);
}

/// 달력 날짜 차이. 서머타임 지역에서 하루가 23·25시간이어도 틀리지 않게 UTC로 센다(007).
int _daysBetween(DateTime from, DateTime to) => DateTime.utc(
  to.year,
  to.month,
  to.day,
).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

final _monthDayKo = DateFormat('M/d');
final _fullDateKo = DateFormat('yyyy.MM.dd');
final _dateTimeKo = DateFormat('yyyy.MM.dd HH:mm');

/// 날짜에도 앱의 다른 숫자와 같은 0~9를 쓴다(007). 아랍어는 기본값이 아랍 숫자(١٢)라
/// 횟수(1/3)와 한 화면에 섞인다. 날짜 선택기에도 적용되도록 앱을 시작할 때 한 번 부른다.
void useLatinDateDigits() =>
    DateFormat.useNativeDigitsByDefaultFor('ar', false);

// 다른 언어의 날짜 기호는 GlobalMaterialLocalizations가 그 언어를 읽을 때 준비한다.
bool _isKo(AppLocalizations l) => l.localeName == 'ko';

String formatMonthDay(DateTime when, AppLocalizations l) =>
    (_isKo(l) ? _monthDayKo : DateFormat.Md(l.localeName)).format(when);

String formatFullDate(DateTime when, AppLocalizations l) =>
    (_isKo(l) ? _fullDateKo : DateFormat.yMd(l.localeName)).format(when);

/// 날짜와 시각. 백업을 만든 때 표시에 쓴다.
String formatDateTime(DateTime when, AppLocalizations l) =>
    (_isKo(l) ? _dateTimeKo : DateFormat.yMd(l.localeName).add_jm()).format(
      when,
    );

/// 착용 날짜 표기(#39): "오늘" / "어제" / "M/d". 착용 기록 시트 제목과 토스트에 쓴다.
String formatWearDay(
  DateTime day,
  AppLocalizations l, {
  required DateTime now,
}) {
  final delta = _daysBetween(day, now);
  if (delta == 0) return l.today;
  if (delta == 1) return l.yesterday;
  return formatMonthDay(day, l);
}

/// "—" 폴백 처리. nullable DateTime을 표시할 때 사용한다.
String formatMonthDayOrDash(DateTime? when, AppLocalizations l) =>
    when == null ? '—' : formatMonthDay(when, l);
