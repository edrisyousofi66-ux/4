import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rate_now/app/router.dart';
import 'package:rate_now/core/theme/app_theme.dart';
import 'package:rate_now/features/settings/providers/settings_providers.dart';
import 'package:rate_now/l10n/app_locale.dart';
import 'package:rate_now/l10n/app_strings.dart';

/// Root widget: wires theme, language, text direction and routing.
class RateNowApp extends ConsumerWidget {
  const RateNowApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLocale = ref.watch(appLocaleProvider);
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      onGenerateTitle: (context) => context.s.appName,
      debugShowCheckedModeBanner: false,
      locale: appLocale.locale,
      supportedLocales: AppLocale.supportedLocales,
      localizationsDelegates: const [
        AppStrings.delegate,
        PashtoCupertinoDelegate(),
        ...GlobalMaterialLocalizations.delegates,
      ],
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}

/// Provides fallback Cupertino localization for Pashto.
class PashtoCupertinoDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const PashtoCupertinoDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'ps';

  @override
  Future<CupertinoLocalizations> load(Locale locale) {
    return GlobalCupertinoLocalizations.delegate.load(
      const Locale('en'),
    );
  }

  @override
  bool shouldReload(PashtoCupertinoDelegate old) => false;
}
