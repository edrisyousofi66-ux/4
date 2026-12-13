import 'package:rate_now/core/constants/currencies.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';
import 'package:rate_now/l10n/app_strings.dart';

/// Pashto.
/// A native Pashto speaker should review these strings before release.
class AppStringsPs extends AppStrings {
  const AppStringsPs();

  @override
  String get navHome => 'کور';
  @override
  String get navSettings => 'تنظیمات';

  @override
  String get homeRatesTitle => 'د افغانستان د بازار نرخونه';
  @override
  String get homeRatesSubtitle => 'په ښارونو کې د امریکايي ډالر نرخ په افغانۍ';

  @override
  String get dataUnavailable => 'معلومات نشته';
  @override
  String get dataUnavailableHint =>
      'د دې ښار لپاره تر اوسه معتبر نرخ نه دی ترلاسه شوی.';

  @override
  String get statusVerified => 'تایید شوی';
  @override
  String get statusSingleSource => 'یوه سرچینه';
  @override
  String get statusManual => 'لاسي ثبت';
  @override
  String get statusStale => 'زوړ';
  @override
  String get statusUnavailable => 'نشته';
  @override
  String get statusSample => 'نمونه';

  @override
  String get buy => 'پیرود';
  @override
  String get sell => 'پلور';
  @override
  String get source => 'سرچینه';
  @override
  String get publishedAt => 'د خپرېدو وخت';

  @override
  String get sampleDataNotice => 'نمونه او غیرریښتینی؛ یوازې د آزموینې لپاره.';

  @override
  String get settingsTitle => 'تنظیمات';
  @override
  String get languageLabel => 'ژبه';
  @override
  String get themeLabel => 'بڼه';
  @override
  String get themeSystem => 'د سیستم مطابق';
  @override
  String get themeLight => 'روښانه';
  @override
  String get themeDark => 'تیاره';

  @override
  String get pairConnector => 'په';

  @override
  String perUnits(String formattedUnit) => 'د $formattedUnit واحدونو لپاره';

  @override
  String cityName(MarketCity city) => switch (city) {
        MarketCity.herat => 'هرات',
        MarketCity.kabul => 'کابل',
        MarketCity.kandahar => 'کندهار',
        MarketCity.mazarSharif => 'مزار شریف',
      };

  @override
  String currencyName(Currency currency) => switch (currency) {
        Currency.afn => 'افغانۍ',
        Currency.usd => 'امریکايي ډالر',
        Currency.irr => 'د ایران ریال',
        Currency.irt => 'د ایران تومان',
        Currency.pkr => 'پاکستاني روپۍ',
        Currency.eur => 'یورو',
        Currency.aed => 'اماراتي درهم',
        Currency.tryLira => 'ترکي لیره',
        Currency.gbp => 'برتانوي پاؤنډ',
        Currency.sar => 'سعودي ریال',
        Currency.cny => 'چیني یوان',
        Currency.inr => 'هندي روپۍ',
        Currency.cad => 'کاناډايي ډالر',
        Currency.aud => 'آسترالیايي ډالر',
      };

  @override
  String rateTypeName(RateType type) => switch (type) {
        RateType.global => 'نړیوال نرخ',
        RateType.bank => 'بانکي نرخ',
        RateType.market => 'د بازار نرخ',
        RateType.adminManual => 'د مدیر لاسي نرخ',
      };
}
