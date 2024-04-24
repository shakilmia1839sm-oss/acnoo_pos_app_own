import 'package:flutter/services.dart';

class AcnooInputNumberFormatter {
  //-------------------Comma Separator-------------------//
  static _NumberCommaFormatter get commaSeparator => _NumberCommaFormatter();

  //-------------------Percent Formatter-------------------//
  static _PercentInputFormatter get percentSeparator =>
      _PercentInputFormatter();
}

class _NumberCommaFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final cleanText = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');

    final parts = cleanText.split('.');

    // Ensure only one dot is allowed
    if (parts.length > 2 || cleanText.startsWith('.')) {
      // If more than one dot or starts with a dot, discard the latest dot
      return oldValue;
    }

    if (parts.length > 1) {
      // Ensure only two decimal places are allowed
      parts[1] = parts[1].length > 2 ? parts[1].substring(0, 2) : parts[1];
    }

    final formattedText = parts.join('.');
    final thousandSeparatedText = _formatNumber(formattedText);

    return newValue.copyWith(
      text: thousandSeparatedText,
      selection: TextSelection.collapsed(offset: thousandSeparatedText.length),
    );
  }

  String _formatNumber(String text) {
    final regExp = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    return text.replaceAllMapped(regExp, (match) => '${match[1]},');
  }
}

class _PercentInputFormatter extends TextInputFormatter {
  final RegExp _regExp = RegExp(r'^(\d{0,2}(\.\d{0,2})?)$');

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final newText = newValue.text;

    // If the new text is exactly "100", allow it without further checks
    if (newText == "100") return newValue;

    // Check if the new text matches the regex
    if (_regExp.hasMatch(newText)) {
      final parsedValue = double.tryParse(newText) ?? 0.0;
      // If the parsed value is within the range 0.00 to 100.00
      if (parsedValue >= 0.00 && parsedValue <= 100.00) {
        // If the new text contains a dot
        if (newText.contains('.')) {
          // Check if the number of digits after the dot is not more than 2
          final decimalDigits = newText.split('.').last.length;
          if (decimalDigits <= 2) {
            return newValue;
          }
        } else {
          return newValue;
        }
      }
    }

    // If the new text doesn't meet the conditions, return the old value
    return oldValue;
  }
}
