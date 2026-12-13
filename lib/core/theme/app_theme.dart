import 'package:flutter/material.dart';
import 'package:rate_now/core/theme/rate_colors.dart';

/// Material 3 light and dark themes for RATE NOW.
///
/// Fonts: the system font is used for now. Persian/Dari/Pashto text relies on
/// the device's Arabic-script fallback font. A bundled Arabic-script font can
/// be added later by placing the font files in assets and setting
/// `fontFamily` here.
abstract final class AppTheme {
  /// Deep green-teal seed: calm, "financial" feel in both themes.
  static const Color seed = Color(0xFF0E6B5C);

  static ThemeData light() => _build(Brightness.light, RateColors.light);

  static ThemeData dark() => _build(Brightness.dark, RateColors.dark);

  static ThemeData _build(Brightness brightness, RateColors rateColors) {
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      extensions: <ThemeExtension<dynamic>>[rateColors],
    );
  }
}
