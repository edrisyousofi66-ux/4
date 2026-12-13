import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rate_now/features/market/data/dab_rate_service.dart';
import 'package:rate_now/core/constants/currencies.dart';
import 'package:rate_now/features/market/domain/market_rate.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';

/// Local cash-market rates must come from verified city-specific exchange
/// shops/admin submissions. No such feed is configured yet, so these remain
/// unavailable instead of displaying invented prices.
final featuredRatesProvider = Provider<List<MarketRate>>((ref) {
  return [
    for (final city in MarketCity.values)
      MarketRate.unavailable(
        base: Currency.usd,
        quote: Currency.afn,
        type: RateType.market,
        city: city,
      ),
  ];
});

/// DAB daily indicative rates for all supported currencies.
final dabReferenceRatesProvider = FutureProvider<List<MarketRate>>((ref) {
  return DabRateService().fetchRates();
});

/// Compatibility provider for any existing USD-only consumer.
final dabUsdAfnProvider = FutureProvider<MarketRate>((ref) async {
  final rates = await ref.watch(dabReferenceRatesProvider.future);
  return rates.firstWhere(
    (rate) => rate.base == Currency.usd,
    orElse: () => MarketRate.unavailable(
      base: Currency.usd,
      quote: Currency.afn,
      type: RateType.bank,
    ),
  );
});
