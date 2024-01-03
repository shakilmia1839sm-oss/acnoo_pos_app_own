import 'package:flutter/services.dart';

class AcnooInputNumberFormatter {
  //-------------------Comma Separator-------------------//
  static _NumberCommaFormatter get commaSeparator => _NumberCommaFormatter();

  //-------------------Decimal Separator-------------------//
  static FilteringTextInputFormatter get percentSeparator =>
      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}'));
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

// class _PercentNumberFormatter extends TextInputFormatter {
//   @override
//   TextEditingValue formatEditUpdate(
//     TextEditingValue oldValue,
//     TextEditingValue newValue,
//   ) {
//     final cleanText = newValue.text.replaceAll(RegExp(r'[^\d.]'), '');

//     // Ensure only one dot is allowed
//     final dotCount = cleanText.split('.').length - 1;
//     if (dotCount > 1) {
//       return oldValue;
//     }

//     final parts = cleanText.split('.');

//     // If there are more than one dot or empty string after dot, discard the latest input
//     if (parts.last.isEmpty) {
//       return oldValue;
//     }

//     // Ensure only three digits before the dot and two decimal places
//     parts[0] = parts[0].length > 3 ? parts[0].substring(0, 3) : parts[0];
//     parts[1] = parts[1].length > 2 ? parts[1].substring(0, 2) : parts[1];

//     // If the value is less than or equal to zero, allow only 0
//     if (double.tryParse(parts.join('.')) == null ||
//         double.parse(parts.join('.')) <= 0) {
//       return TextEditingValue(
//         text: '0',
//         selection: TextSelection.collapsed(offset: 1),
//       );
//     }

//     // Limit the input to a maximum value of 100
//     if (double.parse(parts[0]) > 100) {
//       return TextEditingValue(
//         text: '100',
//         selection: TextSelection.collapsed(offset: 3),
//       );
//     }

//     final formattedText = parts.join('.');
//     return newValue.copyWith(
//       text: formattedText,
//       selection: TextSelection.collapsed(offset: formattedText.length),
//     );
//   }
// }
