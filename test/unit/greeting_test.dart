// #18 — 시각별 홈 인사말.

import 'package:closetimo/core/utils/greeting.dart';
import 'package:flutter_test/flutter_test.dart';
import '../support/l10n.dart';

void main() {
  test('시각에 따라 아침/오후/저녁 인사를 고른다', () {
    expect(greetingFor(DateTime(2026, 1, 1, 5), koL10n), '좋은 아침입니다');
    expect(greetingFor(DateTime(2026, 1, 1, 11, 59), koL10n), '좋은 아침입니다');
    expect(greetingFor(DateTime(2026, 1, 1, 12), koL10n), '좋은 오후입니다');
    expect(greetingFor(DateTime(2026, 1, 1, 16), koL10n), '좋은 오후입니다');
    expect(greetingFor(DateTime(2026, 1, 1, 18), koL10n), '좋은 저녁입니다');
    expect(greetingFor(DateTime(2026, 1, 1, 23), koL10n), '좋은 저녁입니다');
    expect(greetingFor(DateTime(2026, 1, 1, 2), koL10n), '좋은 저녁입니다');
  });
}
