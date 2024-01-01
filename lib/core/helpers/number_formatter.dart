import 'package:flutter/services.dart';

class AcnooInputNumberFormatter {
  //-------------------Comma Separator-------------------//
  static _NumberInputFormatter get commaSeparator => _NumberInputFormatter();

  //-------------------Decimal Separator-------------------//
  static FilteringTextInputFormatter get decimalFilter =>
      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}'));
}

class _NumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final cleanText = newValue.text.replaceAll(',', '');
    final thousandSeparatedText = _formatNumber(cleanText);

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
