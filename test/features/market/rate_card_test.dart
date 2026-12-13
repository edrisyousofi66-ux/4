import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rate_now/core/constants/currencies.dart';
import 'package:rate_now/core/theme/app_theme.dart';
import 'package:rate_now/features/market/domain/market_rate.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';
import 'package:rate_now/features/market/presentation/widgets/rate_card.dart';
import 'package:rate_now/l10n/app_locale.dart';
import 'package:rate_now/l10n/app_strings.dart';

Future<void> _pumpCard(
  WidgetTester tester,
  MarketRate rate, {
  AppLocale locale = AppLocale.fa,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      locale: locale.locale,
      supportedLocales: AppLocale.supportedLocales,
      localizationsDelegates: const [
        AppStrings.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: AppTheme.light(),
      home: Scaffold(body: RateCard(rate: rate)),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('unavailable rate shows only "information not available"',
      (tester) async {
    final rate = MarketRate.unavailable(
      base: Currency.usd,
      quote: Currency.afn,
      type: RateType.market,
      city: MarketCity.herat,
    );
    await _pumpCard(tester, rate);

    expect(find.text('اطلاعات موجود نیست'), findsOneWidget);
    expect(find.text('هرات'), findsOneWidget);
    // No digits at all: no invented numbers.
    expect(find.textContaining(RegExp(r'[0-9\u06F0-\u06F9]')), findsNothing);
  });

  testWidgets('sample rate is always labeled as sample and unreal',
      (tester) async {
    final rate = MarketRate(
      base: Currency.usd,
      quote: Currency.afn,
      type: RateType.market,
      status: RateStatus.sample,
      city: MarketCity.kabul,
      buy: 70.5,
      sell: 71,
    );
    await _pumpCard(tester, rate);

    expect(find.text('نمونه'), findsOneWidget); // status chip
    expect(find.text('نمونه و غیرواقعی؛ فقط برای آزمایش.'), findsOneWidget);
    expect(find.text('\u06F7\u06F0\u066B\u06F5\u06F0'), findsOneWidget); // 70.50
    expect(find.text('\u06F7\u06F1\u066B\u06F0\u06F0'), findsOneWidget); // 71.00
  });

  testWidgets('verified rate shows source and publish time', (tester) async {
    final rate = MarketRate(
      base: Currency.usd,
      quote: Currency.afn,
      type: RateType.market,
      status: RateStatus.verified,
      city: MarketCity.herat,
      buy: 70,
      sell: 70.5,
      sourceName: 'Test Channel',
      publishedAt: DateTime(2026, 12, 12, 9, 5),
      sourceCount: 2,
    );
    await _pumpCard(tester, rate, locale: AppLocale.en);

    expect(find.text('Verified'), findsOneWidget);
    expect(find.text('Source: Test Channel'), findsOneWidget);
    expect(find.text('Published: 2026/12/12 09:05'), findsOneWidget);
    expect(find.text('70'), findsNothing); // formatted with 2 decimals
    expect(find.text('70.00'), findsOneWidget);
    expect(find.text('70.50'), findsOneWidget);
    expect(find.text('Information not available'), findsNothing);
  });

  testWidgets('stale and single-source rates carry their labels',
      (tester) async {
    MarketRate build(RateStatus status, int count) => MarketRate(
          base: Currency.usd,
          quote: Currency.afn,
          type: RateType.market,
          status: status,
          city: MarketCity.kandahar,
          sell: 70,
          sourceName: 'Channel',
          publishedAt: DateTime(2026, 12, 12, 9),
          sourceCount: count,
        );

    await _pumpCard(tester, build(RateStatus.stale, 1), locale: AppLocale.en);
    expect(find.text('Outdated'), findsOneWidget);

    await _pumpCard(
      tester,
      build(RateStatus.singleSource, 1),
      locale: AppLocale.en,
    );
    expect(find.text('Single source'), findsOneWidget);
  });

  testWidgets('units other than 1 are shown', (tester) async {
    final rate = MarketRate(
      base: Currency.pkr,
      quote: Currency.afn,
      type: RateType.bank,
      status: RateStatus.sample,
      value: 25,
      unit: 1000,
    );
    await _pumpCard(tester, rate, locale: AppLocale.en);
    expect(find.text('per 1,000 units'), findsOneWidget);
  });
}
