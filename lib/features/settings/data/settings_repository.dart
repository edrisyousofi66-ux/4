import 'package:flutter/material.dart' show ThemeMode;
import 'package:rate_now/l10n/app_locale.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists the user's language and theme choice on the device.
class SettingsRepository {
  SettingsRepository(this._prefs);

  static const String localeKey = 'settings.locale';
  static const String themeModeKey = 'settings.theme_mode';

  final SharedPreferences _prefs;

  /// The saved language, or null if none was saved or the value is unknown.
  AppLocale? readLocale() => AppLocale.fromTag(_prefs.getString(localeKey));

  Future<void> saveLocale(AppLocale locale) async {
    await _prefs.setString(localeKey, locale.tag);
  }

  ThemeMode readThemeMode() {
    return switch (_prefs.getString(themeModeKey)) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    await _prefs.setString(themeModeKey, mode.name);
  }
}
