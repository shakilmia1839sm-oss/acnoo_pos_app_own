extension RemoveComma on String {
  String get removeComma => this.replaceAll(',', '');
}

extension AddCommaSeparator on num {
  String get addCommaSeparator => this.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
}
