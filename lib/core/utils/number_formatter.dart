/// Digit and separator style used when displaying numbers.
enum DigitStyle {
  /// 0123456789 with "," thousands and "." decimal separators.
  western,

  /// Persian digits with Arabic thousands (U+066C) and decimal (U+066B)
  /// separators.
  persian;

  /// Converts an ASCII numeric string (digits, ',', '.', '-', '/', ':', ' ')
  /// into this style. Only use it on numeric text, never on words.
  String localize(String ascii) {
    if (this == DigitStyle.western) return ascii;
    final buffer = StringBuffer();
    for (final unit in ascii.codeUnits) {
      if (unit >= 0x30 && unit <= 0x39) {
        buffer.writeCharCode(0x06F0 + (unit - 0x30));
      } else if (unit == 0x2C) {
        buffer.writeCharCode(0x066C);
      } else if (unit == 0x2E) {
        buffer.writeCharCode(0x066B);
      } else {
        buffer.writeCharCode(unit);
      }
    }
    return buffer.toString();
  }
}

/// Formats numbers for display. Pure Dart, no Flutter dependency, so it is
/// fully unit-testable.
class NumberFormatter {
  const NumberFormatter(this.digits);

  final DigitStyle digits;

  /// Values at or above this magnitude are rejected rather than shown wrongly.
  static const double maxSupportedMagnitude = 1e15;

  /// Formats [value] with thousands grouping and a bounded number of decimals.
  ///
  /// Trailing zeros are removed down to [minFractionDigits]. A value that
  /// rounds to zero is shown as "0" without a minus sign.
  /// Throws [ArgumentError] for NaN, infinity, huge values or an invalid
  /// fraction-digit range.
  String format(
    num value, {
    int maxFractionDigits = 2,
    int minFractionDigits = 0,
    bool grouping = true,
  }) {
    if (value.isNaN || value.isInfinite) {
      throw ArgumentError.value(value, 'value', 'must be a finite number');
    }
    if (value.abs() >= maxSupportedMagnitude) {
      throw ArgumentError.value(value, 'value', 'magnitude must be below 1e15');
    }
    if (minFractionDigits < 0 ||
        maxFractionDigits < minFractionDigits ||
        maxFractionDigits > 20) {
      throw ArgumentError(
        'Invalid fraction digits: min=$minFractionDigits max=$maxFractionDigits',
      );
    }

    final fixed = value.abs().toStringAsFixed(maxFractionDigits);
    final dot = fixed.indexOf('.');
    final integerPart = dot == -1 ? fixed : fixed.substring(0, dot);
    var fraction = dot == -1 ? '' : fixed.substring(dot + 1);
    while (fraction.length > minFractionDigits && fraction.endsWith('0')) {
      fraction = fraction.substring(0, fraction.length - 1);
    }

    final nonZero = RegExp('[1-9]');
    final isZero =
        !integerPart.contains(nonZero) && !fraction.contains(nonZero);
    final sign = (value < 0 && !isZero) ? '-' : '';
    final grouped = grouping ? _group(integerPart) : integerPart;
    final text = fraction.isEmpty ? '$sign$grouped' : '$sign$grouped.$fraction';
    return digits.localize(text);
  }

  static String _group(String integerDigits) {
    final buffer = StringBuffer();
    for (var i = 0; i < integerDigits.length; i++) {
      final remaining = integerDigits.length - i;
      buffer.write(integerDigits[i]);
      if (remaining > 1 && remaining % 3 == 1) buffer.write(',');
    }
    return buffer.toString();
  }
}
