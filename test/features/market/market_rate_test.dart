import 'package:flutter_test/flutter_test.dart';
import 'package:rate_now/core/constants/currencies.dart';
import 'package:rate_now/features/market/domain/market_rate.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';

MarketRate _verified({
  double? buy = 70.0,
  double? sell = 70.5,
  String? sourceName = 'Test Source',
  DateTime? publishedAt,
  int sourceCount = 2,
  RateStatus status = RateStatus.verified,
}) {
  return MarketRate(
    base: Currency.usd,
    quote: Currency.afn,
    type: RateType.market,
    status: status,
    city: MarketCity.herat,
    buy: buy,
    sell: sell,
    sourceName: sourceName,
    publishedAt: publishedAt ?? DateTime(2026, 12, 12, 10),
    sourceCount: sourceCount,
  );
}

void main() {
  group('MarketRate.unavailable', () {
    test('has no values and is not a sample', () {
      final rate = MarketRate.unavailable(
        base: Currency.usd,
        quote: Currency.afn,
        type: RateType.market,
        city: MarketCity.kabul,
      );
      expect(rate.status, RateStatus.unavailable);
      expect(rate.hasValues, isFalse);
      expect(rate.isSample, isFalse);
      expect(rate.buy, isNull);
      expect(rate.sell, isNull);
      expect(rate.value, isNull);
      expect(rate.pairKey, 'USD_AFN');
    });

    test('cannot carry values', () {
      expect(
        () => MarketRate(
          base: Currency.usd,
          quote: Currency.afn,
          type: RateType.market,
          status: RateStatus.unavailable,
          city: MarketCity.herat,
          buy: 70,
        ),
        throwsArgumentError,
      );
    });
  });

  group('real rates', () {
    test('a valid verified rate is created', () {
      final rate = _verified();
      expect(rate.status, RateStatus.verified);
      expect(rate.hasValues, isTrue);
      expect(rate.sourceName, 'Test Source');
    });

    test('require a source name', () {
      expect(() => _verified(sourceName: null), throwsArgumentError);
      expect(() => _verified(sourceName: '   '), throwsArgumentError);
    });

    test('require a publish time', () {
      expect(
        () => MarketRate(
          base: Currency.usd,
          quote: Currency.afn,
          type: RateType.market,
          status: RateStatus.singleSource,
          city: MarketCity.herat,
          buy: 70,
          sourceName: 'Source',
          sourceCount: 1,
        ),
        throwsArgumentError,
      );
    });

    test('require sourceCount of at least 1', () {
      expect(() => _verified(sourceCount: 0), throwsArgumentError);
    });

    test('require at least one value', () {
      expect(() => _verified(buy: null, sell: null), throwsArgumentError);
    });

    test('reject zero, negative, NaN and infinite values', () {
      expect(() => _verified(buy: 0), throwsArgumentError);
      expect(() => _verified(buy: -1), throwsArgumentError);
      expect(() => _verified(buy: double.nan), throwsArgumentError);
      expect(() => _verified(sell: double.infinity), throwsArgumentError);
    });

    test('stale and manual statuses also require attribution', () {
      expect(
        () => _verified(status: RateStatus.stale, sourceName: null),
        throwsArgumentError,
      );
      expect(
        () => _verified(status: RateStatus.manual, sourceName: null),
        throwsArgumentError,
      );
    });
  });

  group('sample rates', () {
    test('are created without a source and flagged as sample', () {
      final rate = MarketRate(
        base: Currency.usd,
        quote: Currency.afn,
        type: RateType.market,
        status: RateStatus.sample,
        city: MarketCity.herat,
        buy: 70,
        sell: 71,
      );
      expect(rate.isSample, isTrue);
      expect(rate.sourceName, isNull);
    });

    test('can never pretend to have a source', () {
      expect(
        () => MarketRate(
          base: Currency.usd,
          quote: Currency.afn,
          type: RateType.market,
          status: RateStatus.sample,
          city: MarketCity.herat,
          buy: 70,
          sourceName: 'Some Real Channel',
        ),
        throwsArgumentError,
      );
      expect(
        () => MarketRate(
          base: Currency.usd,
          quote: Currency.afn,
          type: RateType.market,
          status: RateStatus.sample,
          city: MarketCity.herat,
          buy: 70,
          sourceCount: 2,
        ),
        throwsArgumentError,
      );
    });
  });

  group('structural rules', () {
    test('base and quote must differ', () {
      expect(
        () => MarketRate(
          base: Currency.usd,
          quote: Currency.usd,
          type: RateType.global,
          status: RateStatus.sample,
          value: 1,
        ),
        throwsArgumentError,
      );
    });

    test('unit must be at least 1', () {
      expect(
        () => MarketRate(
          base: Currency.pkr,
          quote: Currency.afn,
          type: RateType.bank,
          status: RateStatus.sample,
          value: 1,
          unit: 0,
        ),
        throwsArgumentError,
      );
    });

    test('market rates require a city', () {
      expect(
        () => MarketRate(
          base: Currency.usd,
          quote: Currency.afn,
          type: RateType.market,
          status: RateStatus.sample,
          buy: 70,
        ),
        throwsArgumentError,
      );
    });

    test('equal rates compare equal', () {
      expect(_verified(), _verified());
      expect(_verified().hashCode, _verified().hashCode);
      expect(_verified(), isNot(_verified(sell: 71)));
    });
  });

  group('enum ids', () {
    test('round-trip through fromId / fromCode', () {
      for (final city in MarketCity.values) {
        expect(MarketCity.fromId(city.id), city);
      }
      for (final type in RateType.values) {
        expect(RateType.fromId(type.id), type);
      }
      for (final status in RateStatus.values) {
        expect(RateStatus.fromId(status.id), status);
      }
      for (final currency in Currency.values) {
        expect(Currency.fromCode(currency.code), currency);
      }
      expect(Currency.fromCode(' usd '), Currency.usd);
      expect(Currency.fromCode('XXX'), isNull);
      expect(MarketCity.fromId('nowhere'), isNull);
    });

    test('all 14 required currencies exist, Toman and Rial are separate', () {
      expect(Currency.values.length, 14);
      expect(Currency.irr, isNot(Currency.irt));
    });
  });
}
