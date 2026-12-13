import 'dart:ui';

import 'package:rate_now/core/utils/number_formatter.dart';

/// The four app languages.
enum AppLocale {
  /// Persian (Iran-style wording).
  fa('fa', Locale('fa'), 'فارسی', DigitStyle.persian),

  /// Dari (Afghanistan).
  faAf('fa-AF', Locale('fa', 'AF'), 'دری', DigitStyle.persian),

  /// Pashto.
  ps('ps', Locale('ps'), 'پښتو', DigitStyle.persian),

  /// English.
  en('en', Locale('en'), 'English', DigitStyle.western);

  const AppLocale(this.tag, this.locale, this.nativeName, this.digitStyle);

  /// Stable string stored in preferences.
  final String tag;

  final Locale locale;

  /// Language name written in its own language.
  final String nativeName;

  final DigitStyle digitStyle;

  /// Persian, Dari and Pashto are right-to-left; English is left-to-right.
  bool get isRtl => this != AppLocale.en;

  static List<Locale> get supportedLocales =>
      AppLocale.values.map((l) => l.locale).toList(growable: false);

  static AppLocale? fromTag(String? tag) {
    if (tag == null) return null;
    for (final locale in AppLocale.values) {
      if (locale.tag == tag) return locale;
    }
    return null;
  }

  /// Picks the best app language for a device locale. Unknown languages fall
  /// back to Dari, the primary market language.
  static AppLocale resolve(Locale device) {
    switch (device.languageCode) {
      case 'ps':
        return AppLocale.ps;
      case 'en':
        return AppLocale.en;
      case 'fa':
        return device.countryCode == 'AF' ? AppLocale.faAf : AppLocale.fa;
      default:
        return AppLocale.faAf;
    }
  }
}
