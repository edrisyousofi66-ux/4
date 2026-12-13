import 'package:flutter/foundation.dart' show SynchronousFuture;
import 'package:flutter/widgets.dart';
import 'package:rate_now/core/constants/currencies.dart';
import 'package:rate_now/core/utils/number_formatter.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';
import 'package:rate_now/l10n/app_locale.dart';
import 'package:rate_now/l10n/strings/app_strings_en.dart';
import 'package:rate_now/l10n/strings/app_strings_fa.dart';
import 'package:rate_now/l10n/strings/app_strings_fa_af.dart';
import 'package:rate_now/l10n/strings/app_strings_ps.dart';

/// Typed UI strings. Every language implements every getter, so a missing
/// translation is a compile error, not a blank label at runtime.
abstract class AppStrings {
  const AppStrings();

  static const LocalizationsDelegate<AppStrings> delegate =
      _AppStringsDelegate();

  static AppStrings of(BuildContext context) =>
      Localizations.of<AppStrings>(context, AppStrings)!;

  static AppStrings forLocale(Locale locale) {
    switch (locale.languageCode) {
      case 'fa':
        return locale.countryCode == 'AF'
            ? const AppStringsFaAf()
            : const AppStringsFa();
      case 'ps':
        return const AppStringsPs();
      default:
        return const AppStringsEn();
    }
  }

  /// Brand name, identical in every language.
  String get appName => 'RATE NOW';

  String get navHome;
  String get navSettings;

  String get homeRatesTitle;
  String get homeRatesSubtitle;

  String get dataUnavailable;
  String get dataUnavailableHint;

  String get statusVerified;
  String get statusSingleSource;
  String get statusManual;
  String get statusStale;
  String get statusUnavailable;
  String get statusSample;

  String get buy;
  String get sell;
  String get source;
  String get publishedAt;

  String get sampleDataNotice;

  String get settingsTitle;
  String get languageLabel;
  String get themeLabel;
  String get themeSystem;
  String get themeLight;
  String get themeDark;

  /// Word between two currencies, e.g. "USD to AFN".
  String get pairConnector;

  /// "per 100 units". [formattedUnit] is already formatted for display.
  String perUnits(String formattedUnit);

  String cityName(MarketCity city);
  String currencyName(Currency currency);
  String rateTypeName(RateType type);

  String pairLabel(Currency base, Currency quote) =>
      '${currencyName(base)} $pairConnector ${currencyName(quote)}';

  String statusLabel(RateStatus status) {
    return switch (status) {
      RateStatus.verified => statusVerified,
      RateStatus.singleSource => statusSingleSource,
      RateStatus.manual => statusManual,
      RateStatus.stale => statusStale,
      RateStatus.unavailable => statusUnavailable,
      RateStatus.sample => statusSample,
    };
  }
}

class _AppStringsDelegate extends LocalizationsDelegate<AppStrings> {
  const _AppStringsDelegate();

  @override
  bool isSupported(Locale locale) =>
      const ['fa', 'ps', 'en'].contains(locale.languageCode);

  @override
  Future<AppStrings> load(Locale locale) =>
      SynchronousFuture<AppStrings>(AppStrings.forLocale(locale));

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppStrings> old) => false;
}

/// Shortcuts used by widgets.
extension AppStringsContext on BuildContext {
  AppStrings get s => AppStrings.of(this);

  /// Digit style for the active language.
  DigitStyle get digitStyle =>
      AppLocale.resolve(Localizations.localeOf(this)).digitStyle;
}
