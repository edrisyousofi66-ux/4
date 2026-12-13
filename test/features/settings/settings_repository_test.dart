import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_test/flutter_test.dart';
import 'package:rate_now/features/settings/data/settings_repository.dart';
import 'package:rate_now/l10n/app_locale.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<SettingsRepository> _repo(Map<String, Object> initial) async {
  SharedPreferences.setMockInitialValues(initial);
  final prefs = await SharedPreferences.getInstance();
  return SettingsRepository(prefs);
}

void main() {
  test('defaults: no saved locale, system theme', () async {
    final repo = await _repo({});
    expect(repo.readLocale(), isNull);
    expect(repo.readThemeMode(), ThemeMode.system);
  });

  test('locale round-trips for every language', () async {
    final repo = await _repo({});
    for (final locale in AppLocale.values) {
      await repo.saveLocale(locale);
      expect(repo.readLocale(), locale);
    }
  });

  test('theme mode round-trips', () async {
    final repo = await _repo({});
    for (final mode in ThemeMode.values) {
      await repo.saveThemeMode(mode);
      expect(repo.readThemeMode(), mode);
    }
  });

  test('unknown stored values fall back safely', () async {
    final repo = await _repo({
      SettingsRepository.localeKey: 'xx',
      SettingsRepository.themeModeKey: 'neon',
    });
    expect(repo.readLocale(), isNull);
    expect(repo.readThemeMode(), ThemeMode.system);
  });
}
