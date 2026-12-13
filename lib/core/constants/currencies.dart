/// Currencies supported by RATE NOW.
///
/// Note: IRT (Iranian Toman) is not an ISO 4217 code. It is kept as a
/// separate unit on purpose, because the product treats Toman and Rial as two
/// distinct currencies (1 Toman = 10 Rials).
enum Currency {
  afn('AFN'),
  usd('USD'),
  irr('IRR'),
  irt('IRT'),
  pkr('PKR'),
  eur('EUR'),
  aed('AED'),
  tryLira('TRY'),
  gbp('GBP'),
  sar('SAR'),
  cny('CNY'),
  inr('INR'),
  cad('CAD'),
  aud('AUD');

  const Currency(this.code);

  /// Three-letter code (IRT is informal, see above).
  final String code;

  /// Returns the currency for [code] (case-insensitive) or null if unknown.
  static Currency? fromCode(String code) {
    final upper = code.trim().toUpperCase();
    for (final currency in Currency.values) {
      if (currency.code == upper) return currency;
    }
    return null;
  }
}
