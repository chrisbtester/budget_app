import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

final _currency = NumberFormat.simpleCurrency(decimalDigits: 2);
final _currencyWhole = NumberFormat.simpleCurrency(decimalDigits: 0);

String formatCents(int cents, {bool whole = false}) =>
    (whole ? _currencyWhole : _currency).format(cents / 100);

/// Parses user input like "10.5" or "$1,234.56" to cents; null if invalid.
int? parseCents(String input) {
  final cleaned = input.replaceAll(RegExp(r'[^0-9.]'), '');
  if (cleaned.isEmpty) return null;
  final d = double.tryParse(cleaned);
  if (d == null) return null;
  return (d * 100).round();
}

String centsToInput(int cents) => (cents / 100).toStringAsFixed(2);

/// Allows digits and at most two decimal places.
class CurrencyInputFormatter extends TextInputFormatter {
  static final _re = RegExp(r'^\d*\.?\d{0,2}$');
  @override
  TextEditingValue formatEditUpdate(
          TextEditingValue oldValue, TextEditingValue newValue) =>
      _re.hasMatch(newValue.text) ? newValue : oldValue;
}

String formatMonthLabel(String monthYear) {
  final p = monthYear.split('-');
  return DateFormat.yMMMM().format(DateTime(int.parse(p[0]), int.parse(p[1])));
}

String formatApr(int basisPoints) => '${(basisPoints / 100).toStringAsFixed(2)}%';
