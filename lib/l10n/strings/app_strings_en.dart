import 'package:rate_now/core/constants/currencies.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';
import 'package:rate_now/l10n/app_strings.dart';

class AppStringsEn extends AppStrings {
  const AppStringsEn();

  @override
  String get navHome => 'Home';
  @override
  String get navSettings => 'Settings';

  @override
  String get homeRatesTitle => 'Afghanistan market rates';
  @override
  String get homeRatesSubtitle => 'US Dollar to Afghani by city';

  @override
  String get dataUnavailable => 'Information not available';
  @override
  String get dataUnavailableHint =>
      'No verified rate has been received for this city yet.';

  @override
  String get statusVerified => 'Verified';
  @override
  String get statusSingleSource => 'Single source';
  @override
  String get statusManual => 'Manual entry';
  @override
  String get statusStale => 'Outdated';
  @override
  String get statusUnavailable => 'Unavailable';
  @override
  String get statusSample => 'Sample';

  @override
  String get buy => 'Buy';
  @override
  String get sell => 'Sell';
  @override
  String get source => 'Source';
  @override
  String get publishedAt => 'Published';

  @override
  String get sampleDataNotice => 'Sample and unreal data. For testing only.';

  @override
  String get settingsTitle => 'Settings';
  @override
  String get languageLabel => 'Language';
  @override
  String get themeLabel => 'Appearance';
  @override
  String get themeSystem => 'System';
  @override
  String get themeLight => 'Light';
  @override
  String get themeDark => 'Dark';

  @override
  String get pairConnector => 'to';

  @override
  String perUnits(String formattedUnit) => 'per $formattedUnit units';

  @override
  String cityName(MarketCity city) => switch (city) {
        MarketCity.herat => 'Herat',
        MarketCity.kabul => 'Kabul',
        MarketCity.kandahar => 'Kandahar',
        MarketCity.mazarSharif => 'Mazar-i-Sharif',
      };

  @override
  String currencyName(Currency currency) => switch (currency) {
        Currency.afn => 'Afghan Afghani',
        Currency.usd => 'US Dollar',
        Currency.irr => 'Iranian Rial',
        Currency.irt => 'Iranian Toman',
        Currency.pkr => 'Pakistani Rupee',
        Currency.eur => 'Euro',
        Currency.aed => 'UAE Dirham',
        Currency.tryLira => 'Turkish Lira',
        Currency.gbp => 'British Pound',
        Currency.sar => 'Saudi Riyal',
        Currency.cny => 'Chinese Yuan',
        Currency.inr => 'Indian Rupee',
        Currency.cad => 'Canadian Dollar',
        Currency.aud => 'Australian Dollar',
      };

  @override
  String rateTypeName(RateType type) => switch (type) {
        RateType.global => 'Global rate',
        RateType.bank => 'Bank rate',
        RateType.market => 'Market rate',
        RateType.adminManual => 'Admin manual rate',
      };
}
