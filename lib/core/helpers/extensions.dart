import 'dart:ui';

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

DateTime getFromAndToDate(String filter) {
  switch (filter) {
    case "Daily":
      return DateTime.now();
    case "Weekly":
      return DateTime.now().subtract(Duration(days: 7));
    case "Monthly":
      return DateTime.now().subtract(Duration(days: 30));
    case "Yearly":
      return DateTime.now().subtract(Duration(days: 365));
    default:
      return DateTime.now();
  }
}

extension AddCommaSeparator on num {
  String get addCommaSeparator {
    if (this % 1 == 0 || this.toString().split('.').last.length <= 0) {
      return this.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
    } else {
      return this.toStringAsFixed(2).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},');
    }
  }

  num get decimal2 => num.parse(this.toStringAsFixed(2));
}

extension DateTimeExtension on String {
  String addTimeWithDate(String time) {
    if (time.toUpperCase().contains('AM') ||
        time.toUpperCase().contains('PM')) {
      List<String> timeParts =
          time.replaceAll(RegExp('[^0-9:]'), '').split(':');
      int hour = int.parse(timeParts[0]);
      int minute = int.parse(timeParts[1]);

      if (time.toUpperCase().contains('PM') && hour != 12) {
        hour += 12;
      } else if (time.contains('AM') && hour == 12) {
        hour = 0;
      }

      String formattedTime = '$hour:${minute.toString().padLeft(2, '0')}:00';

      return "$this $formattedTime";
    } else {
      return "$this $time";
    }
  }
}

extension ResponsiveValues on num {
  double fWidth(Size screenSize) {
    final _widthFactor = screenSize.width / 414;

    return this * _widthFactor;
  }

  double fHeight(Size screenSize) {
    // var _sizeDiff = 896 / 414;
    final _heightFactor = screenSize.height / 896;
    return this * _heightFactor;
  }
}

extension AcnooListExt<T> on List<T> {
  T? lastWhereOrNull(bool Function(T element) test) {
    final _reversedList = [...this.reversed];
    for (final element in _reversedList) {
      if (test(element)) return element;
    }
    return null;
  }
}
