import 'package:rate_now/core/utils/number_formatter.dart';

/// Formats [time] in the device's local time as `yyyy/MM/dd HH:mm`
/// (Gregorian). A Solar Hijri (Jalali) display option is planned for a later
/// stage; until then dates are Gregorian in every language.
String formatTimestamp(DateTime time, DigitStyle digits) {
  final local = time.toLocal();
  String two(int n) => n.toString().padLeft(2, '0');
  final text = '${local.year}/${two(local.month)}/${two(local.day)} '
      '${two(local.hour)}:${two(local.minute)}';
  return digits.localize(text);
}
