import 'package:rate_now/core/constants/currencies.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';
import 'package:rate_now/l10n/app_strings.dart';

/// Persian.
class AppStringsFa extends AppStrings {
  const AppStringsFa();

  @override
  String get navHome => 'خانه';
  @override
  String get navSettings => 'تنظیمات';

  @override
  String get homeRatesTitle => 'نرخ‌های بازار افغانستان';
  @override
  String get homeRatesSubtitle => 'نرخ دلار آمریکا به افغانی در شهرها';

  @override
  String get dataUnavailable => 'اطلاعات موجود نیست';
  @override
  String get dataUnavailableHint =>
      'هنوز نرخ معتبری برای این شهر دریافت نشده است.';

  @override
  String get statusVerified => 'تأییدشده';
  @override
  String get statusSingleSource => 'یک منبع';
  @override
  String get statusManual => 'ثبت دستی';
  @override
  String get statusStale => 'قدیمی';
  @override
  String get statusUnavailable => 'در دسترس نیست';
  @override
  String get statusSample => 'نمونه';

  @override
  String get buy => 'خرید';
  @override
  String get sell => 'فروش';
  @override
  String get source => 'منبع';
  @override
  String get publishedAt => 'زمان انتشار';

  @override
  String get sampleDataNotice => 'نمونه و غیرواقعی؛ فقط برای آزمایش.';

  @override
  String get settingsTitle => 'تنظیمات';
  @override
  String get languageLabel => 'زبان';
  @override
  String get themeLabel => 'ظاهر برنامه';
  @override
  String get themeSystem => 'مطابق سیستم';
  @override
  String get themeLight => 'روشن';
  @override
  String get themeDark => 'تاریک';

  @override
  String get pairConnector => 'به';

  @override
  String perUnits(String formattedUnit) => 'برای $formattedUnit واحد';

  @override
  String cityName(MarketCity city) => switch (city) {
        MarketCity.herat => 'هرات',
        MarketCity.kabul => 'کابل',
        MarketCity.kandahar => 'قندهار',
        MarketCity.mazarSharif => 'مزار شریف',
      };

  @override
  String currencyName(Currency currency) => switch (currency) {
        Currency.afn => 'افغانی افغانستان',
        Currency.usd => 'دلار آمریکا',
        Currency.irr => 'ریال ایران',
        Currency.irt => 'تومان ایران',
        Currency.pkr => 'روپیه پاکستان',
        Currency.eur => 'یورو',
        Currency.aed => 'درهم امارات',
        Currency.tryLira => 'لیر ترکیه',
        Currency.gbp => 'پوند بریتانیا',
        Currency.sar => 'ریال عربستان',
        Currency.cny => 'یوآن چین',
        Currency.inr => 'روپیه هند',
        Currency.cad => 'دلار کانادا',
        Currency.aud => 'دلار استرالیا',
      };

  @override
  String rateTypeName(RateType type) => switch (type) {
        RateType.global => 'نرخ جهانی',
        RateType.bank => 'نرخ بانکی',
        RateType.market => 'نرخ بازار',
        RateType.adminManual => 'نرخ ثبت‌شده توسط مدیر',
      };
}
