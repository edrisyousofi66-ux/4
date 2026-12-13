import 'package:flutter_test/flutter_test.dart';
import 'package:rate_now/core/utils/number_formatter.dart';
import 'package:rate_now/core/utils/time_format.dart';

void main() {
  const western = NumberFormatter(DigitStyle.western);
  const persian = NumberFormatter(DigitStyle.persian);

  group('NumberFormatter (western)', () {
    test('groups thousands and rounds to max fraction digits', () {
      expect(western.format(12345.678), '12,345.68');
      expect(western.format(1234567), '1,234,567');
      expect(western.format(1000), '1,000');
      expect(western.format(999), '999');
    });

    test('trims trailing zeros down to minFractionDigits', () {
      expect(western.format(70), '70');
      expect(western.format(70.5), '70.5');
      expect(western.format(70.5, minFractionDigits: 2), '70.50');
      expect(
        western.format(0.2512, maxFractionDigits: 4, minFractionDigits: 2),
        '0.2512',
      );
    });

    test('handles zero and negatives', () {
      expect(western.format(0), '0');
      expect(western.format(-1234.5), '-1,234.5');
      expect(western.format(-0.001), '0');
    });

    test('can disable grouping', () {
      expect(western.format(1234567, grouping: false), '1234567');
    });

    test('rejects invalid input', () {
      expect(() => western.format(double.nan), throwsArgumentError);
      expect(() => western.format(double.infinity), throwsArgumentError);
      expect(() => western.format(1e15), throwsArgumentError);
      expect(
        () => western.format(1, minFractionDigits: 3, maxFractionDigits: 2),
        throwsArgumentError,
      );
      expect(() => western.format(1, maxFractionDigits: 21), throwsArgumentError);
    });
  });

  group('NumberFormatter (persian)', () {
    test('uses Persian digits and Arabic separators', () {
      expect(
        persian.format(12345.5),
        '\u06F1\u06F2\u066C\u06F3\u06F4\u06F5\u066B\u06F5',
      );
    });

    test('negative numbers keep the minus sign', () {
      expect(persian.format(-7), '-\u06F7');
    });
  });

  group('formatTimestamp', () {
    final time = DateTime(2026, 12, 12, 9, 5);

    test('western digits', () {
      expect(formatTimestamp(time, DigitStyle.western), '2026/12/12 09:05');
    });

    test('persian digits', () {
      expect(
        formatTimestamp(time, DigitStyle.persian),
        '\u06F2\u06F0\u06F2\u06F6/\u06F1\u06F2/\u06F1\u06F2 '
        '\u06F0\u06F9:\u06F0\u06F5',
      );
    });
  });
}
