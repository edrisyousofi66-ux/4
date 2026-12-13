import 'package:rate_now/core/constants/currencies.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';

/// One displayable rate: how many [quote] units buy [unit] units of [base].
///
/// The constructor enforces the product rules so invalid or misleading rates
/// cannot exist in the app:
/// * no value may be zero, negative, NaN or infinite;
/// * an unavailable rate carries no numbers at all;
/// * a real rate (verified, single source, manual, stale) must name its source
///   and publish time;
/// * a sample rate must NOT carry a source (it can never pass as real data);
/// * a market rate must name its city.
class MarketRate {
  factory MarketRate({
    required Currency base,
    required Currency quote,
    required RateType type,
    required RateStatus status,
    MarketCity? city,
    double? buy,
    double? sell,
    double? value,
    int unit = 1,
    String? sourceName,
    DateTime? publishedAt,
    DateTime? updatedAt,
    int sourceCount = 0,
  }) {
    if (base == quote) {
      throw ArgumentError('base and quote must differ (got ${base.code}).');
    }
    if (unit < 1) {
      throw ArgumentError.value(unit, 'unit', 'must be at least 1');
    }
    if (type == RateType.market && city == null) {
      throw ArgumentError('A market rate requires a city.');
    }
    for (final entry in {'buy': buy, 'sell': sell, 'value': value}.entries) {
      final number = entry.value;
      if (number != null && (!number.isFinite || number <= 0)) {
        throw ArgumentError.value(
          number,
          entry.key,
          'must be a finite number greater than zero',
        );
      }
    }

    final hasNumbers = buy != null || sell != null || value != null;
    final trimmedSource = sourceName?.trim();

    if (status == RateStatus.unavailable) {
      if (hasNumbers) {
        throw ArgumentError('An unavailable rate must not carry values.');
      }
    } else if (!hasNumbers) {
      throw ArgumentError('Status ${status.id} requires at least one value.');
    }

    if (status.requiresAttribution) {
      if (trimmedSource == null || trimmedSource.isEmpty) {
        throw ArgumentError('Status ${status.id} requires a source name.');
      }
      if (publishedAt == null) {
        throw ArgumentError('Status ${status.id} requires a publish time.');
      }
      if (sourceCount < 1) {
        throw ArgumentError('Status ${status.id} requires sourceCount >= 1.');
      }
    }

    if (status == RateStatus.sample) {
      if (trimmedSource != null && trimmedSource.isNotEmpty) {
        throw ArgumentError('A sample rate must not carry a source name.');
      }
      if (sourceCount != 0) {
        throw ArgumentError('A sample rate must have sourceCount 0.');
      }
    }

    return MarketRate._(
      base: base,
      quote: quote,
      type: type,
      status: status,
      city: city,
      buy: buy,
      sell: sell,
      value: value,
      unit: unit,
      sourceName: (trimmedSource == null || trimmedSource.isEmpty)
          ? null
          : trimmedSource,
      publishedAt: publishedAt,
      updatedAt: updatedAt,
      sourceCount: sourceCount,
    );
  }

  /// A rate with no valid data. The UI shows "information not available".
  factory MarketRate.unavailable({
    required Currency base,
    required Currency quote,
    required RateType type,
    MarketCity? city,
  }) {
    return MarketRate(
      base: base,
      quote: quote,
      type: type,
      status: RateStatus.unavailable,
      city: city,
    );
  }

  const MarketRate._({
    required this.base,
    required this.quote,
    required this.type,
    required this.status,
    required this.city,
    required this.buy,
    required this.sell,
    required this.value,
    required this.unit,
    required this.sourceName,
    required this.publishedAt,
    required this.updatedAt,
    required this.sourceCount,
  });

  final Currency base;
  final Currency quote;
  final RateType type;
  final RateStatus status;
  final MarketCity? city;

  /// Dealer buy price (null if not quoted).
  final double? buy;

  /// Dealer sell price (null if not quoted).
  final double? sell;

  /// Single-value rate (global or bank rates; null if not applicable).
  final double? value;

  /// The price is for this many units of [base] (1, 100, 1000...).
  final int unit;

  /// Display name of the source (e.g. channel name). Null only for
  /// unavailable and sample rates.
  final String? sourceName;

  /// When the source published this rate (not when we received it).
  final DateTime? publishedAt;

  /// When our system last updated this rate.
  final DateTime? updatedAt;

  /// How many independent sources agree on this rate.
  final int sourceCount;

  bool get hasValues => status.hasValues;

  bool get isSample => status == RateStatus.sample;

  /// Stable key such as `USD_AFN`.
  String get pairKey => '${base.code}_${quote.code}';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MarketRate &&
          other.base == base &&
          other.quote == quote &&
          other.type == type &&
          other.status == status &&
          other.city == city &&
          other.buy == buy &&
          other.sell == sell &&
          other.value == value &&
          other.unit == unit &&
          other.sourceName == sourceName &&
          other.publishedAt == publishedAt &&
          other.updatedAt == updatedAt &&
          other.sourceCount == sourceCount;

  @override
  int get hashCode => Object.hash(
        base,
        quote,
        type,
        status,
        city,
        buy,
        sell,
        value,
        unit,
        sourceName,
        publishedAt,
        updatedAt,
        sourceCount,
      );

  @override
  String toString() =>
      'MarketRate($pairKey, ${type.id}, ${status.id}, city: ${city?.id})';
}
