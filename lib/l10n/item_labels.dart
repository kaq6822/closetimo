// 007 — 데이터 모델 값(종류·계절·속성 코드 등)의 화면 라벨과 속성 로직용 문구.
//
// 저장 값은 언어와 무관한 enum·코드이고 라벨만 여기서 앱 언어로 바꾼다.
// 카탈로그에 코드를 추가하면 ARB 키와 아래 switch도 추가한다(가드: test/unit/l10n_test.dart).

import '../data/models/item.dart';
import '../data/models/item_attributes.dart';
import '../generated/l10n/app_localizations.dart';

extension CategoryL10n on Category {
  String labelOf(AppLocalizations l) => switch (this) {
    Category.outer => l.categoryOuter,
    Category.top => l.categoryTop,
    Category.bottom => l.categoryBottom,
    Category.onepiece => l.categoryOnepiece,
    Category.shoes => l.categoryShoes,
    Category.bag => l.categoryBag,
    Category.accessory => l.categoryAccessory,
    Category.activewear => l.categoryActivewear,
    Category.etc => l.categoryEtc,
    Category.uncategorized => l.categoryUncategorized,
  };
}

extension HomeBucketL10n on HomeBucket {
  String labelOf(AppLocalizations l) => switch (this) {
    HomeBucket.outer => l.categoryOuter,
    HomeBucket.top => l.categoryTop,
    HomeBucket.bottom => l.categoryBottom,
    HomeBucket.others => l.bucketOthers,
  };
}

extension SeasonL10n on Season {
  String labelOf(AppLocalizations l) => switch (this) {
    Season.spring => l.seasonSpring,
    Season.summer => l.seasonSummer,
    Season.autumn => l.seasonAutumn,
    Season.winter => l.seasonWinter,
  };
}

extension ArchiveReasonL10n on ArchiveReason {
  String labelOf(AppLocalizations l) => switch (this) {
    ArchiveReason.unspecified => l.archiveReasonNone,
    ArchiveReason.seasonal => l.archiveReasonSeasonal,
    ArchiveReason.noLongerOwned => l.archiveReasonNoLongerOwned,
  };
}

extension ItemPurposeL10n on ItemPurpose {
  String labelOf(AppLocalizations l) => switch (this) {
    ItemPurpose.sport => l.purposeSport,
    ItemPurpose.daily => l.purposeDaily,
    ItemPurpose.work => l.purposeWork,
    ItemPurpose.outing => l.purposeOuting,
    ItemPurpose.formal => l.purposeFormal,
    ItemPurpose.travel => l.purposeTravel,
    ItemPurpose.home => l.purposeHome,
  };
}

extension CareMethodL10n on CareMethod {
  String labelOf(AppLocalizations l) => switch (this) {
    CareMethod.dryClean => l.careDryClean,
    CareMethod.machine => l.careMachine,
    CareMethod.handWash => l.careHandWash,
    CareMethod.unspecified => l.careUnspecified,
  };
}

extension WashGroupL10n on WashGroup {
  String labelOf(AppLocalizations l) => switch (this) {
    WashGroup.handCare => l.washGroupHandCare,
    WashGroup.denim => l.washGroupDenim,
    WashGroup.light => l.washGroupLight,
    WashGroup.dark => l.washGroupDark,
    WashGroup.unsorted => l.washGroupUnsorted,
  };
}

extension SubTypeDefL10n on SubTypeDef {
  String labelOf(AppLocalizations l) => _subType(l, code, labelKo);
}

extension ColorDefL10n on ColorDef {
  String labelOf(AppLocalizations l) => _color(l, code, labelKo);
}

extension AttributeDefL10n on AttributeDef {
  /// 소재·패턴 코드는 서로 겹치지 않는다.
  String labelOf(AppLocalizations l) => _attribute(l, code, labelKo);
}

String _subType(AppLocalizations l, String code, String fallback) =>
    switch (code) {
      'tshirt' => l.subTypeTshirt,
      'shirt' => l.subTypeShirt,
      'knit' => l.subTypeKnit,
      'sweatshirt' => l.subTypeSweatshirt,
      'hoodie' => l.subTypeHoodie,
      'sleeveless' => l.subTypeSleeveless,
      'polo' => l.subTypePolo,
      'jeans' => l.subTypeJeans,
      'slacks' => l.subTypeSlacks,
      'cotton_pants' => l.subTypeCottonPants,
      'shorts' => l.subTypeShorts,
      'skirt' => l.subTypeSkirt,
      'jogger' => l.subTypeJogger,
      'leggings' => l.subTypeLeggings,
      'coat' => l.subTypeCoat,
      'padding' => l.subTypePadding,
      'jacket' => l.subTypeJacket,
      'blazer' => l.subTypeBlazer,
      'jumper' => l.subTypeJumper,
      'cardigan' => l.subTypeCardigan,
      'vest' => l.subTypeVest,
      'dress' => l.subTypeDress,
      'jumpsuit' => l.subTypeJumpsuit,
      'sneakers' => l.subTypeSneakers,
      'dress_shoes' => l.subTypeDressShoes,
      'boots' => l.subTypeBoots,
      'sandals' => l.subTypeSandals,
      'loafers' => l.subTypeLoafers,
      'backpack' => l.subTypeBackpack,
      'shoulder_bag' => l.subTypeShoulderBag,
      'tote_bag' => l.subTypeToteBag,
      'cross_bag' => l.subTypeCrossBag,
      'clutch' => l.subTypeClutch,
      'hat' => l.subTypeHat,
      'scarf' => l.subTypeScarf,
      'belt' => l.subTypeBelt,
      'gloves' => l.subTypeGloves,
      'socks' => l.subTypeSocks,
      'jewelry' => l.subTypeJewelry,
      'watch' => l.subTypeWatch,
      'eyewear' => l.subTypeEyewear,
      'tie' => l.subTypeTie,
      _ => fallback,
    };

String _color(AppLocalizations l, String code, String fallback) =>
    switch (code) {
      'black' => l.colorBlack,
      'white' => l.colorWhite,
      'gray' => l.colorGray,
      'ivory' => l.colorIvory,
      'beige' => l.colorBeige,
      'camel' => l.colorCamel,
      'brown' => l.colorBrown,
      'navy' => l.colorNavy,
      'blue' => l.colorBlue,
      'skyblue' => l.colorSkyblue,
      'denim' => l.colorDenim,
      'green' => l.colorGreen,
      'khaki' => l.colorKhaki,
      'red' => l.colorRed,
      'burgundy' => l.colorBurgundy,
      'pink' => l.colorPink,
      'purple' => l.colorPurple,
      'yellow' => l.colorYellow,
      'orange' => l.colorOrange,
      _ => fallback,
    };

String _attribute(AppLocalizations l, String code, String fallback) =>
    switch (code) {
      'cotton' => l.materialCotton,
      'wool' => l.materialWool,
      'cashmere' => l.materialCashmere,
      'denim' => l.materialDenim,
      'leather' => l.materialLeather,
      'linen' => l.materialLinen,
      'silk' => l.materialSilk,
      'synthetic' => l.materialSynthetic,
      'solid' => l.patternSolid,
      'stripe' => l.patternStripe,
      'check' => l.patternCheck,
      'dot' => l.patternDot,
      'graphic' => l.patternGraphic,
      'floral' => l.patternFloral,
      _ => fallback,
    };

/// 중심 명사가 꾸밈말보다 앞에 오는 언어.
const _nounFirstLanguages = {'es', 'fr', 'it', 'pt', 'ro', 'ar', 'he'};

/// 앱 언어로 자동 이름·이름 추론·검색을 하기 위한 문구. 같은 언어면 같은 값으로 본다.
class LocalizedAttributeTexts extends AttributeTexts {
  const LocalizedAttributeTexts(this._l);

  final AppLocalizations _l;

  static final Map<String, NameKeywords> _keywordCache = {};

  @override
  String category(Category value) => value.labelOf(_l);
  @override
  String subType(SubTypeDef def) => def.labelOf(_l);
  @override
  String color(ColorDef def) => def.labelOf(_l);
  @override
  String material(AttributeDef def) => def.labelOf(_l);
  @override
  String pattern(AttributeDef def) => def.labelOf(_l);
  @override
  String season(Season value) => value.labelOf(_l);
  @override
  String get untitled => _l.untitledItem;
  @override
  String get genericItem => _l.autoNameGenericItem;
  @override
  String colorAndKind(String color, String kind) =>
      _l.autoNameColorKind(color, kind);
  @override
  bool get nounFirst =>
      _nounFirstLanguages.contains(_l.localeName.split('_').first);

  @override
  NameKeywords get keywords =>
      _keywordCache[_l.localeName] ??= NameKeywords.parse(
        subTypes: _l.nameKeywordsSubTypes,
        colors: _l.nameKeywordsColors,
        materials: _l.nameKeywordsMaterials,
        patterns: _l.nameKeywordsPatterns,
      );

  @override
  bool operator ==(Object other) =>
      other is LocalizedAttributeTexts && other._l.localeName == _l.localeName;

  @override
  int get hashCode => _l.localeName.hashCode;
}

/// 지원하는 모든 언어의 문구. 저장된 이름이 자동 이름인지 판별할 때 쓴다 — 자동 이름은
/// 만든 시점의 언어로 저장되므로 앱 언어가 바뀐 뒤에도 알아볼 수 있어야 한다.
final List<AttributeTexts> allAttributeTexts = [
  for (final locale in AppLocalizations.supportedLocales)
    LocalizedAttributeTexts(lookupAppLocalizations(locale)),
];

/// 세탁 전문가 팁. 순서만 의미가 있다.
List<String> laundryTipsOf(AppLocalizations l) => [
  l.laundryTip1,
  l.laundryTip2,
  l.laundryTip3,
  l.laundryTip4,
  l.laundryTip5,
  l.laundryTip6,
  l.laundryTip7,
  l.laundryTip8,
  l.laundryTip9,
  l.laundryTip10,
];
