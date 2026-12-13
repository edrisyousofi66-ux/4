import 'package:flutter/material.dart';

/// Foreground/background pair for a status chip.
@immutable
class StatusTone {
  const StatusTone({required this.foreground, required this.background});

  final Color foreground;
  final Color background;

  static StatusTone lerp(StatusTone a, StatusTone b, double t) => StatusTone(
        foreground: Color.lerp(a.foreground, b.foreground, t)!,
        background: Color.lerp(a.background, b.background, t)!,
      );
}

/// App-specific semantic colors that Material's ColorScheme does not cover.
@immutable
class RateColors extends ThemeExtension<RateColors> {
  const RateColors({
    required this.verified,
    required this.singleSource,
    required this.manual,
    required this.stale,
    required this.sample,
  });

  final StatusTone verified;
  final StatusTone singleSource;
  final StatusTone manual;
  final StatusTone stale;
  final StatusTone sample;

  static const RateColors light = RateColors(
    verified: StatusTone(
      foreground: Color(0xFF0B6B3A),
      background: Color(0xFFD9F2E3),
    ),
    singleSource: StatusTone(
      foreground: Color(0xFF1B5E9B),
      background: Color(0xFFDCEBFA),
    ),
    manual: StatusTone(
      foreground: Color(0xFF4A3AA8),
      background: Color(0xFFE6E2FA),
    ),
    stale: StatusTone(
      foreground: Color(0xFF8A4B00),
      background: Color(0xFFFFE8C7),
    ),
    sample: StatusTone(
      foreground: Color(0xFF8B1E6B),
      background: Color(0xFFF8DDF0),
    ),
  );

  static const RateColors dark = RateColors(
    verified: StatusTone(
      foreground: Color(0xFF7BDCA6),
      background: Color(0xFF12392A),
    ),
    singleSource: StatusTone(
      foreground: Color(0xFF8EC5F4),
      background: Color(0xFF173250),
    ),
    manual: StatusTone(
      foreground: Color(0xFFB9B0F5),
      background: Color(0xFF2B2557),
    ),
    stale: StatusTone(
      foreground: Color(0xFFFFC46B),
      background: Color(0xFF4A3410),
    ),
    sample: StatusTone(
      foreground: Color(0xFFF2A6DB),
      background: Color(0xFF4A1D3D),
    ),
  );

  @override
  RateColors copyWith({
    StatusTone? verified,
    StatusTone? singleSource,
    StatusTone? manual,
    StatusTone? stale,
    StatusTone? sample,
  }) {
    return RateColors(
      verified: verified ?? this.verified,
      singleSource: singleSource ?? this.singleSource,
      manual: manual ?? this.manual,
      stale: stale ?? this.stale,
      sample: sample ?? this.sample,
    );
  }

  @override
  RateColors lerp(ThemeExtension<RateColors>? other, double t) {
    if (other is! RateColors) return this;
    return RateColors(
      verified: StatusTone.lerp(verified, other.verified, t),
      singleSource: StatusTone.lerp(singleSource, other.singleSource, t),
      manual: StatusTone.lerp(manual, other.manual, t),
      stale: StatusTone.lerp(stale, other.stale, t),
      sample: StatusTone.lerp(sample, other.sample, t),
    );
  }
}
