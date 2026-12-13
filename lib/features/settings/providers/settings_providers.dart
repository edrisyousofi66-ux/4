import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rate_now/features/settings/data/settings_repository.dart';
import 'package:rate_now/l10n/app_locale.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Must be overridden in `main()` (and in tests) with a real instance.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden with a SharedPreferences '
    'instance.',
  );
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(sharedPreferencesProvider));
});

class AppLocaleNotifier extends Notifier<AppLocale> {
  @override
  AppLocale build() {
    final saved = ref.read(settingsRepositoryProvider).readLocale();
    return saved ?? AppLocale.resolve(PlatformDispatcher.instance.locale);
  }

  Future<void> select(AppLocale locale) async {
    state = locale;
    await ref.read(settingsRepositoryProvider).saveLocale(locale);
  }
}

final appLocaleProvider =
    NotifierProvider<AppLocaleNotifier, AppLocale>(AppLocaleNotifier.new);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ref.read(settingsRepositoryProvider).readThemeMode();

  Future<void> select(ThemeMode mode) async {
    state = mode;
    await ref.read(settingsRepositoryProvider).saveThemeMode(mode);
  }
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);
