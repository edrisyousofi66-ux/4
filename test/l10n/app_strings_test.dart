import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:rate_now/core/constants/currencies.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';
import 'package:rate_now/l10n/app_locale.dart';
import 'package:rate_now/l10n/app_strings.dart';

void main() {
  group('AppLocale', () {
    test('tags round-trip', () {
      for (final locale in AppLocale.values) {
        expect(AppLocale.fromTag(locale.tag), locale);
      }
      expect(AppLocale.fromTag(null), isNull);
      expect(AppLocale.fromTag('de'), isNull);
    });

    test('direction: Persian, Dari and Pashto are RTL, English is LTR', () {
      expect(AppLocale.fa.isRtl, isTrue);
      expect(AppLocale.faAf.isRtl, isTrue);
      expect(AppLocale.ps.isRtl, isTrue);
      expect(AppLocale.en.isRtl, isFalse);
    });

    test('device locale resolution', () {
      expect(AppLocale.resolve(const Locale('en', 'US')), AppLocale.en);
      expect(AppLocale.resolve(const Locale('ps')), AppLocale.ps);
      expect(AppLocale.resolve(const Locale('fa', 'IR')), AppLocale.fa);
      expect(AppLocale.resolve(const Locale('fa', 'AF')), AppLocale.faAf);
      expect(AppLocale.resolve(const Locale('de')), AppLocale.faAf);
    });

    test('Persian-script languages use Persian digits', () {
      expect(AppLocale.fa.digitStyle.localize('1'), '\u06F1');
      expect(AppLocale.faAf.digitStyle.localize('1'), '\u06F1');
      expect(AppLocale.ps.digitStyle.localize('1'), '\u06F1');
      expect(AppLocale.en.digitStyle.localize('1'), '1');
    });
  });

  group('AppStrings', () {
    for (final appLocale in AppLocale.values) {
      test('${appLocale.tag}: every string is non-empty', () {
        final s = AppStrings.forLocale(appLocale.locale);
        final values = <String>[
          s.appName,
          s.navHome,
          s.navSettings,
          s.homeRatesTitle,
          s.homeRatesSubtitle,
          s.dataUnavailable,
          s.dataUnavailableHint,
          s.statusVerified,
          s.statusSingleSource,
          s.statusManual,
          s.statusStale,
          s.statusUnavailable,
          s.statusSample,
          s.buy,
          s.sell,
          s.source,
          s.publishedAt,
          s.sampleDataNotice,
          s.settingsTitle,
          s.languageLabel,
          s.themeLabel,
          s.themeSystem,
          s.themeLight,
          s.themeDark,
          s.pairConnector,
          s.perUnits('100'),
          for (final city in MarketCity.values) s.cityName(city),
          for (final currency in Currency.values) s.currencyName(currency),
          for (final type in RateType.values) s.rateTypeName(type),
          for (final status in RateStatus.values) s.statusLabel(status),
          s.pairLabel(Currency.usd, Currency.afn),
        ];
        for (final value in values) {
          expect(value.trim(), isNotEmpty);
        }
      });
    }

    test('the required "information not available" wording', () {
      expect(
        AppStrings.forLocale(AppLocale.fa.locale).dataUnavailable,
        'اطلاعات موجود نیست',
      );
      expect(
        AppStrings.forLocale(AppLocale.faAf.locale).dataUnavailable,
        'اطلاعات موجود نیست',
      );
      expect(
        AppStrings.forLocale(AppLocale.en.locale).dataUnavailable,
        'Information not available',
      );
    });

    test('Dari overrides only what differs, Pashto differs from Persian', () {
      final fa = AppStrings.forLocale(AppLocale.fa.locale);
      final faAf = AppStrings.forLocale(AppLocale.faAf.locale);
      final ps = AppStrings.forLocale(AppLocale.ps.locale);
      expect(faAf.currencyName(Currency.usd), isNot(fa.currencyName(Currency.usd)));
      expect(faAf.currencyName(Currency.eur), fa.currencyName(Currency.eur));
      expect(ps.navHome, isNot(fa.navHome));
      expect(ps.cityName(MarketCity.kandahar), isNot(fa.cityName(MarketCity.kandahar)));
    });

    test('sample notice makes clear the data is unreal in every language', () {
      for (final appLocale in AppLocale.values) {
        final s = AppStrings.forLocale(appLocale.locale);
        expect(s.sampleDataNotice, isNotEmpty);
        expect(s.statusSample, isNotEmpty);
      }
    });
  });
}
