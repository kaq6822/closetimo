// T079 — DateFormatter 분기 검증.

import 'package:closetimo/core/utils/date_formatter.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart' show DateFormat;
import '../support/l10n.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('ko_KR');
  });

  final now = DateTime(2026, 5, 19, 12);

  test('오늘', () {
    expect(formatRelative(DateTime(2026, 5, 19, 9), koL10n, now: now), '오늘');
  });

  test('어제', () {
    expect(formatRelative(DateTime(2026, 5, 18), koL10n, now: now), '어제');
  });

  test('N일 전 (2~6일)', () {
    expect(formatRelative(DateTime(2026, 5, 17), koL10n, now: now), '2일 전');
    expect(formatRelative(DateTime(2026, 5, 13), koL10n, now: now), '6일 전');
  });

  test('M/d (7~30일)', () {
    expect(formatRelative(DateTime(2026, 5, 12), koL10n, now: now), '5/12');
    expect(formatRelative(DateTime(2026, 4, 25), koL10n, now: now), '4/25');
  });

  test('yyyy.MM.dd (30일 초과)', () {
    expect(
      formatRelative(DateTime(2026, 1, 1), koL10n, now: now),
      '2026.01.01',
    );
  });

  // 하루가 23시간인 날(미국 2026-03-08)이 끼어도 어제는 어제다. 서머타임이 있는 시간대로
  // 실행할 때(예: TZ=America/New_York) 의미가 있고, 그 밖에서는 항상 통과한다.
  test('서머타임이 시작된 다음 날에도 어제로 표시한다', () {
    final monday = DateTime(2026, 3, 9, 9);
    final sunday = DateTime(2026, 3, 8, 20);
    expect(formatRelative(sunday, koL10n, now: monday), '어제');
    expect(formatWearDay(sunday, koL10n, now: monday), '어제');
  });

  test('날짜 순서는 기기 지역을 따른다', () async {
    await initializeDateFormatting();
    AppLocalizations of(String code) => lookupAppLocalizations(Locale(code));
    final day = DateTime(2026, 4, 3);
    String show(String code, List<Locale> device) =>
        DateFormat.yMd(dateLocaleName(of(code), device)).format(day);

    expect(show('en', const [Locale('en', 'US')]), '4/3/2026');
    expect(show('en', const [Locale('en', 'GB')]), '03/04/2026');
    expect(show('en', const [Locale('en', 'AU')]), '03/04/2026');
    // intl에 형식이 없는 영어권 지역은 영국식, 지역을 모르면 앱 언어 기본값.
    expect(show('en', const [Locale('en', 'DE')]), '03/04/2026');
    // 한국·일본에서 영어를 쓰면 월이 먼저다(iOS와 같다).
    expect(show('en', const [Locale('en', 'KR')]), '4/3/2026');
    expect(show('en', const [Locale('en', 'JP')]), '4/3/2026');
    expect(show('en', const [Locale('th', 'TH')]), '4/3/2026');
    expect(show('fr', const [Locale('fr', 'CA')]), '2026-04-03');
    // 앱 언어와 같은 언어의 지역만 쓴다.
    expect(
      dateLocaleName(of('en'), const [Locale('th', 'TH'), Locale('en', 'GB')]),
      'en_GB',
    );
    expect(dateLocaleName(of('ar'), const [Locale('ar', 'EG')]), 'ar');
    expect(dateLocaleName(koL10n, const [Locale('ko', 'KR')]), 'ko');

    expect(
      datePickerLocale(of('en'), const [Locale('en', 'GB')]),
      const Locale('en', 'GB'),
    );
    // 홍콩 간체 사용자의 선택기가 번체로 바뀌지 않게 중국어에는 지역을 붙이지 않는다.
    const hk = [Locale('zh', 'HK')];
    expect(datePickerLocale(of('zh'), hk), const Locale('zh'));
    const hant = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');
    expect(datePickerLocale(lookupAppLocalizations(hant), hk), hant);
  });

  testWidgets('날짜 선택기의 직접 입력도 화면과 같은 순서다', (tester) async {
    final day = DateTime(2026, 4, 3);
    for (final (code, region) in [
      ('en', 'US'),
      ('en', 'GB'),
      ('en', 'DE'),
      ('en', 'KR'),
      ('fr', 'CA'),
      ('de', 'CH'),
      ('es', 'MX'),
      ('pt', 'PT'),
      ('zh', 'HK'),
    ]) {
      final l = lookupAppLocalizations(Locale(code));
      final device = [Locale(code, region)];
      final material = await GlobalMaterialLocalizations.delegate.load(
        datePickerLocale(l, device),
      );
      expect(
        material.formatCompactDate(day),
        DateFormat.yMd(dateLocaleName(l, device)).format(day),
        reason: '$code-$region',
      );
    }
  });

  test('아랍어 날짜도 0~9 숫자로 표시한다', () async {
    await initializeDateFormatting('ar');
    useLatinDateDigits();
    final ar = lookupAppLocalizations(const Locale('ar'));
    final day = DateTime(2026, 12, 1, 20, 5);
    for (final text in [
      formatMonthDay(day, ar),
      formatFullDate(day, ar),
      formatDateTime(day, ar),
    ]) {
      expect(text, contains('12'));
      expect(text, isNot(matches(RegExp('[٠-٩]'))));
    }
  });

  test('미래 시각은 M/d 폴백', () {
    expect(formatRelative(DateTime(2026, 5, 25), koL10n, now: now), '5/25');
  });

  test('formatMonthDayOrDash — null 처리', () {
    expect(formatMonthDayOrDash(null, koL10n), '—');
    expect(formatMonthDayOrDash(DateTime(2026, 10, 14), koL10n), '10/14');
  });

  test('formatWearDay — 오늘/어제/M/d (#39)', () {
    final at = DateTime(2026, 10, 16, 9);
    expect(formatWearDay(DateTime(2026, 10, 16), koL10n, now: at), '오늘');
    expect(formatWearDay(DateTime(2026, 10, 15, 23), koL10n, now: at), '어제');
    expect(formatWearDay(DateTime(2026, 10, 12), koL10n, now: at), '10/12');
  });
}
