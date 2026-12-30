// #43 — 옷장 필터 조건을 한 줄 문구로 요약한다(다중 선택 바 FR-008b).

import '../../data/models/item.dart';
import '../../data/models/item_attributes.dart';
import '../../data/models/item_filter.dart';
import '../../l10n/item_labels.dart';
import '../../l10n/l10n.dart';

/// [filter]를 "상의 · 용도: 운동 · 입을 수 있음 · 검색 "니트"" 형태로 요약한다.
/// 조건이 없으면 "전체".
String describeItemFilter(ItemFilter filter, AppLocalizations l) {
  String either(Iterable<String> values) => values.reduce(l.filterOr);
  final parts = <String>[];
  if (filter.groupBucket case final bucket?) {
    parts.add(l.bucketAll(bucket.labelOf(l)));
  } else {
    final cats = filter.categories.toList()
      ..sort((a, b) => a.index.compareTo(b.index));
    parts.addAll(cats.map((c) => c.labelOf(l)));
  }
  // 005 — 세부 종류·색상·계절은 같은 축 안 OR이라 '또는'으로 잇는다.
  final subs = [
    for (final d in ItemAttributes.subTypes)
      if (filter.subTypes.contains(d.code)) d.labelOf(l),
  ];
  if (subs.isNotEmpty) parts.add(either(subs));
  final colors = [
    for (final d in ItemAttributes.colors)
      if (filter.colors.contains(d.code)) d.labelOf(l),
  ];
  if (colors.isNotEmpty) parts.add(l.filterColors(either(colors)));
  final seasons = [
    for (final s in Season.values)
      if (filter.seasons.contains(s)) s.labelOf(l),
  ];
  if (seasons.isNotEmpty) parts.add(l.filterSeasons(either(seasons)));
  final purposes = filter.purposes.toList()
    ..sort((a, b) => a.index.compareTo(b.index));
  parts.addAll(purposes.map((p) => l.filterPurpose(p.labelOf(l))));
  // #46 — 같은 축 안은 OR임을 문구로 드러낸다.
  if (filter.tags.isNotEmpty) {
    parts.add(l.filterTags(either(filter.tags.toList()..sort())));
  }
  if (filter.readyToWear) parts.add(l.readyToWear);
  if (filter.season case final s?) parts.add(l.seasonItems(s.labelOf(l)));
  final q = filter.query.trim();
  if (q.isNotEmpty) parts.add(l.filterQuery(q));
  return parts.isEmpty ? l.all : parts.join(' · ');
}
