import 'package:dio/dio.dart';
import 'package:rate_now/core/constants/currencies.dart';
import 'package:rate_now/features/market/domain/market_rate.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';

/// Official indicative reference rates published by Da Afghanistan Bank (DAB)
/// and distributed by Frankfurter. These are NOT local cash buy/sell quotes.
/// The API returns AFN as the base; this service inverts each quote so cards
/// show the familiar number of AFN for one unit of the foreign currency.
class DabRateService {
  DabRateService({Dio? dio})
      : _dio = dio ??
            Dio(BaseOptions(
              baseUrl: 'https://api.frankfurter.dev/v2',
              connectTimeout: const Duration(seconds: 12),
              receiveTimeout: const Duration(seconds: 12),
              headers: const {'Accept': 'application/json'},
            ));

  final Dio _dio;

  /// Fetch every DAB currency pair that RATE NOW currently supports.
  /// Unsupported currencies are deliberately omitted rather than estimated.
  Future<List<MarketRate>> fetchRates() async {
    final response = await _dio.get(
      '/providers/dab/rates',
      queryParameters: {'base': 'AFN'},
    );

    final dynamic body = response.data;
    final List<dynamic> rows = body is List
        ? body
        : body is Map && body['data'] is List
            ? body['data'] as List<dynamic>
            : <dynamic>[];

    if (rows.isEmpty) {
      throw const FormatException('DAB returned no exchange-rate records.');
    }

    final result = <MarketRate>[];
    for (final item in rows) {
      if (item is! Map) continue;
      final row = Map<String, dynamic>.from(item);
      final quoteCode = row['quote']?.toString() ?? '';
      final foreignCurrency = Currency.fromCode(quoteCode);
      if (foreignCurrency == null || foreignCurrency == Currency.afn) continue;

      final rawRate = row['rate'];
      final afnPerForeignUnit =
          1 / (rawRate is num ? rawRate.toDouble() : double.tryParse('$rawRate') ?? 0);
      if (!afnPerForeignUnit.isFinite || afnPerForeignUnit <= 0) continue;

      final dateText = row['date']?.toString();
      if (dateText == null || dateText.isEmpty) continue;
      final publishedAt = DateTime.parse(dateText).toUtc();
      final age = DateTime.now().toUtc().difference(publishedAt);
      final status = age > const Duration(days: 3)
          ? RateStatus.stale
          : RateStatus.singleSource;

      result.add(MarketRate(
        base: foreignCurrency,
        quote: Currency.afn,
        type: RateType.bank,
        status: status,
        value: afnPerForeignUnit,
        sourceName: 'Da Afghanistan Bank (via Frankfurter)',
        publishedAt: publishedAt,
        updatedAt: DateTime.now().toUtc(),
        sourceCount: 1,
      ));
    }

    result.sort((a, b) => a.base.code.compareTo(b.base.code));
    if (result.isEmpty) {
      throw const FormatException('No supported DAB currency pairs were returned.');
    }
    return result;
  }

  /// Backwards-compatible USD/AFN accessor used by older screens/tests.
  Future<MarketRate> fetchUsdAfn() async {
    try {
      final rates = await fetchRates();
      return rates.firstWhere((rate) => rate.base == Currency.usd);
    } catch (_) {
      return MarketRate.unavailable(
        base: Currency.usd,
        quote: Currency.afn,
        type: RateType.bank,
      );
    }
  }
}
