// 스토어 촬영용 샘플 옷장(tool/store). 실제 모델 규칙(derivedStatus)을 그대로 써서
// 화면에 보이는 횟수·상태가 앱에서 나올 수 있는 값이 되게 한다.

import 'dart:io';

import 'package:closetimo/core/persistence/image_store.dart';
import 'package:closetimo/core/utils/clock.dart';
import 'package:closetimo/data/models/item.dart';
import 'package:closetimo/data/models/wear_event.dart';
import 'package:isar_plus/isar_plus.dart';

/// 화면의 인사말·날짜를 고정한다(상태바 시각 9:41과 맞춘다).
class StoreClock implements Clock {
  const StoreClock();

  @override
  DateTime now() => DateTime(2026, 12, 30, 9, 41);
}

class _Garment {
  const _Garment(
    this.file,
    this.name,
    this.category,
    this.subType,
    this.colors,
    this.care,
    this.cycle,
    this.worn,
    this.total,
    this.daysAgo, {
    this.material,
    this.pattern,
    this.seasons = const [Season.autumn, Season.winter],
    this.purposes = const [ItemPurpose.daily],
    this.basket = false,
  });

  final String file;
  final String name;
  final Category category;
  final String subType;
  final List<String> colors;
  final CareMethod care;
  final int cycle;

  /// 마지막 세탁 뒤 착용 횟수.
  final int worn;
  final int total;

  /// 마지막 착용이 며칠 전인지.
  final int daysAgo;
  final String? material;
  final String? pattern;
  final List<Season> seasons;
  final List<ItemPurpose> purposes;
  final bool basket;
}

const _all = Season.values;
const _work = [ItemPurpose.work];

// 등록 순서가 옷장 기본 정렬(최신 등록 우선)의 역순이므로, 먼저 보일 옷을 뒤에 둔다.
const _garments = [
  _Garment(
    'white-sneakers',
    '화이트 스니커즈',
    Category.shoes,
    'sneakers',
    ['white'],
    CareMethod.handWash,
    10,
    6,
    38,
    6,
    material: 'leather',
    seasons: _all,
  ),
  _Garment(
    'canvas-tote',
    '캔버스 토트백',
    Category.bag,
    'tote_bag',
    ['ivory'],
    CareMethod.handWash,
    15,
    4,
    21,
    5,
    material: 'cotton',
    seasons: _all,
  ),
  _Garment(
    'black-dress',
    '블랙 미디 원피스',
    Category.onepiece,
    'dress',
    ['black'],
    CareMethod.dryClean,
    3,
    1,
    5,
    18,
    purposes: [ItemPurpose.formal],
  ),
  _Garment(
    'khaki-chinos',
    '카키 치노 팬츠',
    Category.bottom,
    'cotton_pants',
    ['beige'],
    CareMethod.machine,
    4,
    2,
    16,
    8,
    material: 'cotton',
    seasons: _all,
  ),
  _Garment(
    'denim-jacket',
    '데님 재킷',
    Category.outer,
    'jacket',
    ['denim'],
    CareMethod.machine,
    8,
    3,
    14,
    12,
    material: 'denim',
    seasons: [Season.spring, Season.autumn],
  ),
  _Garment(
    'white-tee',
    '화이트 티셔츠',
    Category.top,
    'tshirt',
    ['white'],
    CareMethod.machine,
    1,
    1,
    26,
    2,
    material: 'cotton',
    seasons: _all,
    basket: true,
  ),
  _Garment(
    'gray-hoodie',
    '그레이 후디',
    Category.top,
    'hoodie',
    ['gray'],
    CareMethod.machine,
    3,
    3,
    19,
    3,
    material: 'cotton',
    basket: true,
  ),
  _Garment(
    'oxford-shirt',
    '옥스퍼드 셔츠',
    Category.top,
    'shirt',
    ['skyblue'],
    CareMethod.machine,
    2,
    2,
    23,
    1,
    material: 'cotton',
    seasons: _all,
    purposes: _work,
    basket: true,
  ),
  _Garment(
    'black-slacks',
    '블랙 슬랙스',
    Category.bottom,
    'slacks',
    ['black'],
    CareMethod.dryClean,
    5,
    2,
    27,
    4,
    material: 'wool',
    seasons: _all,
    purposes: _work,
  ),
  _Garment(
    'stripe-tee',
    '스트라이프 티셔츠',
    Category.top,
    'tshirt',
    ['ivory', 'navy'],
    CareMethod.machine,
    2,
    1,
    17,
    7,
    material: 'cotton',
    pattern: 'stripe',
    seasons: _all,
  ),
  _Garment(
    'green-cardigan',
    '세이지 카디건',
    Category.outer,
    'cardigan',
    ['green'],
    CareMethod.handWash,
    5,
    2,
    11,
    5,
    material: 'wool',
  ),
  _Garment(
    'navy-blazer',
    '네이비 블레이저',
    Category.outer,
    'blazer',
    ['navy'],
    CareMethod.dryClean,
    6,
    3,
    15,
    4,
    material: 'wool',
    purposes: _work,
  ),
  _Garment(
    'indigo-jeans',
    '인디고 데님',
    Category.bottom,
    'jeans',
    ['navy'],
    CareMethod.machine,
    5,
    2,
    31,
    1,
    material: 'denim',
    seasons: _all,
  ),
  _Garment(
    'beige-coat',
    '베이지 울 코트',
    Category.outer,
    'coat',
    ['beige'],
    CareMethod.dryClean,
    10,
    4,
    12,
    1,
    material: 'wool',
    seasons: [Season.winter],
  ),
  _Garment(
    'cable-knit',
    '케이블 니트',
    Category.top,
    'knit',
    ['beige'],
    CareMethod.handWash,
    4,
    2,
    13,
    2,
    material: 'wool',
    pattern: 'solid',
  ),
];

/// 샘플 옷과 착용·세탁 기록을 넣는다. [garmentsDir]는 배경 제거 PNG 폴더다.
Future<void> seedStoreWardrobe(Isar isar, String garmentsDir) async {
  final now = const StoreClock().now();
  final images = ImageStore();
  for (var i = 0; i < _garments.length; i++) {
    final g = _garments[i];
    final id = isar.items.autoIncrement();
    final png = File('$garmentsDir/${g.file}.png');
    if (!png.existsSync()) {
      throw StateError('Missing garment image: ${png.path}');
    }
    DateTime wornAt(int n) =>
        DateTime(now.year, now.month, now.day - g.daysAgo - n * 6, 8, 30);
    final washedAt = DateTime(
      now.year,
      now.month,
      now.day - g.daysAgo - (g.worn - 1) * 6 - 3,
      20,
    );
    final item = Item(
      name: g.name,
      category: g.category,
      washCycle: g.cycle,
      wearSinceWash: g.worn,
      totalWears: g.total,
      careMethod: g.care,
      purposes: g.purposes,
      lastWornAt: wornAt(0),
      lastWashedAt: washedAt,
      inLaundry: g.basket,
      // 가장 오래된 착용 기록(약 226일 전)보다 앞서 등록한 것으로 둔다.
      createdAt: now.subtract(Duration(days: 240 - i)),
      subType: g.subType,
      colors: g.colors,
      seasons: g.seasons,
      material: g.material,
      pattern: g.pattern,
      imagePath: await images.copyTo(png, '$id'),
      cutoutPath: await images.copyCutoutTo(png, '$id'),
    )..id = id;
    item.status = item.derivedStatus;
    isar.write((isar) {
      isar.items.put(item);
      for (var n = 0; n < g.total; n++) {
        // 세탁 전 기록은 세탁일보다 앞에 둔다.
        final at = n < g.worn
            ? wornAt(n)
            : washedAt.subtract(Duration(days: 1 + (n - g.worn) * 6));
        isar.wearEvents.put(
          WearEvent(itemId: id, kind: EventKind.wear, occurredAt: at)
            ..id = isar.wearEvents.autoIncrement(),
        );
      }
      isar.wearEvents.put(
        WearEvent(itemId: id, kind: EventKind.wash, occurredAt: washedAt)
          ..id = isar.wearEvents.autoIncrement(),
      );
    });
  }
}
