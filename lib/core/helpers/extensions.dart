extension AcnooStringExtension on String {
  String get removeComma => this.replaceAll(',', '');

  String _toTitleCase() {
    if (isEmpty) return this;

    var words = split(' ');

    String titleCase = words
        .where((word) => word.isNotEmpty)
        .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');

    return titleCase;
  }

  String get toTitleCase => _toTitleCase();
}

extension AddCommaSeparator on num {
  String get addCommaSeparator => this.toStringAsFixed(2).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
}

extension DateTimeExtension on String {
  String addTimeWithDate(String time) {
    return "$this ${time.replaceAll('AM', ':00').replaceAll('PM', ':00').replaceAll(' ', '')}";
  }
}
