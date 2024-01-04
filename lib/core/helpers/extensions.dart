extension RemoveComma on String {
  String _removeComma() {
    return this.replaceAll(',', '');
  }

  String get removeComma => _removeComma();
}
