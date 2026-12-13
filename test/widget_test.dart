import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rate_now/app/app.dart';
import 'package:rate_now/features/home/presentation/home_page.dart';
import 'package:rate_now/features/market/presentation/widgets/rate_card.dart';
import 'package:rate_now/features/settings/data/settings_repository.dart';
import 'package:rate_now/features/settings/providers/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<SharedPreferences> _prefs(Map<String, Object> values) async {
  SharedPreferences.setMockInitialValues(values);
  return SharedPreferences.getInstance();
}

Future<void> _pumpApp(WidgetTester tester, SharedPreferences prefs) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const RateNowApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('home shows four honest "information not available" cards',
      (tester) async {
    final prefs = await _prefs({SettingsRepository.localeKey: 'fa'});
    await _pumpApp(tester, prefs);

    expect(find.byType(RateCard), findsNWidgets(4));
    expect(find.text('اطلاعات موجود نیست'), findsNWidgets(4));
    for (final city in ['هرات', 'کابل', 'قندهار', 'مزار شریف']) {
      expect(find.text(city), findsOneWidget);
    }
    // Nothing on the home page may look like sample or real data yet.
    expect(find.text('نمونه'), findsNothing);
  });

  testWidgets('text direction follows the language', (tester) async {
    final persian = await _prefs({SettingsRepository.localeKey: 'fa'});
    await _pumpApp(tester, persian);
    expect(
      Directionality.of(tester.element(find.byType(HomePage))),
      TextDirection.rtl,
    );

    final english = await _prefs({SettingsRepository.localeKey: 'en'});
    await _pumpApp(tester, english);
    expect(
      Directionality.of(tester.element(find.byType(HomePage))),
      TextDirection.ltr,
    );
  });

  testWidgets('Pashto and Dari are right-to-left too', (tester) async {
    for (final tag in ['ps', 'fa-AF']) {
      final prefs = await _prefs({SettingsRepository.localeKey: tag});
      await _pumpApp(tester, prefs);
      expect(
        Directionality.of(tester.element(find.byType(HomePage))),
        TextDirection.rtl,
        reason: tag,
      );
    }
  });

  testWidgets('changing language in settings works and is saved',
      (tester) async {
    final prefs = await _prefs({SettingsRepository.localeKey: 'fa'});
    await _pumpApp(tester, prefs);

    await tester.tap(find.text('تنظیمات'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Language'), findsOneWidget);
    expect(prefs.getString(SettingsRepository.localeKey), 'en');
  });

  testWidgets('changing the theme in settings works and is saved',
      (tester) async {
    final prefs = await _prefs({SettingsRepository.localeKey: 'en'});
    await _pumpApp(tester, prefs);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    expect(prefs.getString(SettingsRepository.themeModeKey), 'dark');
  });
}
