// research.md §9 날짜 포맷 규칙. 한국어는 고정 형식, 그 밖의 언어는 지역 관례를 따른다(007).
// • "오늘" / "어제" / "N일 전"  — 7일 이내
// • "M/d"                          — 8~30일
// • "yyyy.MM.dd"                   — 30일 초과 또는 정확 날짜 표기

import 'dart:ui' show Locale, PlatformDispatcher;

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

/// 날짜를 월부터(월/일, 년/월/일) 쓰는 지역. 영어를 쓸 때 iOS가 보이는 순서를 따랐다.
/// 그 밖의 지역은 일/월/년이다.
const _monthBeforeDayRegions = {
  ...{'US', 'AS', 'GU', 'MH', 'MP', 'PA', 'PH', 'PR', 'UM', 'VI'},
  ...{'BI', 'BT', 'CN', 'GL', 'HT', 'HU', 'JP', 'KP', 'KR', 'LK', 'MN'},
  ...{'PY', 'SE', 'TW'},
};

/// 날짜 형식에 쓸 locale 이름. 앱 언어에는 지역이 없으므로 기기 언어 목록([device])에서
/// 같은 언어의 지역을 찾아 붙인다(예: 영국 `en_GB`는 일/월/년). 없으면 앱 언어 그대로다.
String dateLocaleName(AppLocalizations l, [List<Locale>? device]) {
  final language = l.localeName.split('_').first;
  // 아랍어는 지역별 형식이 아랍 숫자를 쓰고([useLatinDateDigits]), 중국어는 지역을 붙이면
  // 날짜 선택기의 간체·번체가 바뀔 수 있어 앱 언어의 형식만 쓴다.
  if (const {'ko', 'ar', 'zh'}.contains(language)) return l.localeName;
  final region = (device ?? PlatformDispatcher.instance.locales)
      .where((d) => d.languageCode == language)
      .firstOrNull
      ?.countryCode;
  if (region == null || region.isEmpty) return l.localeName;
  final name = '${language}_$region';
  if (DateFormat.localeExists(name)) return name;
  if (language == 'en' && !_monthBeforeDayRegions.contains(region)) {
    return 'en_GB';
  }
  return l.localeName;
}

/// 날짜 선택기에 줄 locale. 직접 입력하는 날짜도 화면과 같은 순서로 읽게 한다.
Locale datePickerLocale(AppLocalizations l, [List<Locale>? device]) {
  final app = l.localeName.split('_');
  final date = dateLocaleName(l, device).split('_');
  return Locale.fromSubtags(
    languageCode: app.first,
    scriptCode: app.length > 1 ? app[1] : null,
    countryCode: date.length > 1 && date[1].length == 2 ? date[1] : null,
  );
}

String formatMonthDay(DateTime when, AppLocalizations l) =>
    (_isKo(l) ? _monthDayKo : DateFormat.Md(dateLocaleName(l))).format(when);

String formatFullDate(DateTime when, AppLocalizations l) =>
    (_isKo(l) ? _fullDateKo : DateFormat.yMd(dateLocaleName(l))).format(when);

/// 날짜와 시각. 백업을 만든 때 표시에 쓴다.
String formatDateTime(DateTime when, AppLocalizations l) =>
    (_isKo(l) ? _dateTimeKo : DateFormat.yMd(dateLocaleName(l)).add_jm())
        .format(when);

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
