import 'package:rate_now/core/constants/currencies.dart';
import 'package:rate_now/l10n/strings/app_strings_fa.dart';

/// Dari (Afghanistan). Shares Persian wording and overrides only the terms
/// that are normally written differently in Afghanistan.
/// A native Dari speaker should review these strings before release.
class AppStringsFaAf extends AppStringsFa {
  const AppStringsFaAf();

  @override
  String get homeRatesSubtitle => 'نرخ دالر امریکا به افغانی در شهرها';

  @override
  String currencyName(Currency currency) => switch (currency) {
        Currency.usd => 'دالر امریکا',
        Currency.gbp => 'پوند برتانیه',
        Currency.cad => 'دالر کانادا',
        Currency.aud => 'دالر آسترالیا',
        _ => super.currencyName(currency),
      };
}
