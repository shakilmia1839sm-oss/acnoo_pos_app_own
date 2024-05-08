String addCommaSeparator(num? input) {
  if (input == null) return "0";
  if (input % 1 == 0 || input.toString().split('.').last.isEmpty) {
    return input.toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  } else {
    return input.toStringAsFixed(2).replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
  }
}

String numberToWords(num inputNumber) {
  if (inputNumber == 0) return 'Zero';

  final List<String> units = [
    '',
    'One',
    'Two',
    'Three',
    'Four',
    'Five',
    'Six',
    'Seven',
    'Eight',
    'Nine'
  ];

  final List<String> teens = [
    'Ten',
    'Eleven',
    'Twelve',
    'Thirteen',
    'Fourteen',
    'Fifteen',
    'Sixteen',
    'Seventeen',
    'Eighteen',
    'Nineteen'
  ];

  final List<String> tens = [
    '',
    '',
    'Twenty',
    'Thirty',
    'Forty',
    'Fifty',
    'Sixty',
    'Seventy',
    'Eighty',
    'Ninety'
  ];

  String convertLessThanOneThousand(int number) {
    if (number >= 100) {
      return '${units[number ~/ 100]} Hundred ${convertLessThanOneThousand(number % 100)}';
    } else if (number >= 10 && number <= 19) {
      return teens[number - 10];
    } else {
      return '${tens[number ~/ 10]} ${units[number % 10]}';
    }
  }

  String convert(num number) {
    if (number == 0) {
      return '';
    } else if (number < 1000) {
      return convertLessThanOneThousand(number.toInt()); // Convert to int here
    } else {
      String result = '';
      for (int i = 0; number > 0; i++) {
        if (number % 1000 != 0) {
          result = '${convertLessThanOneThousand(number.toInt() % 1000)} ${[
            '',
            'Thousand',
            'Million',
            'Billion'
          ][i]} $result';
        }
        number ~/= 1000;
      }
      return result.trim();
    }
  }

  return convert(inputNumber);
}
