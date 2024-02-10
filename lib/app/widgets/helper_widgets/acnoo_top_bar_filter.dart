import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../constants.dart';

class AcnooTopbarFilter extends StatefulWidget {
  const AcnooTopbarFilter({
    super.key,
    this.onSelectDate,
  });

  final void Function(String fromDate, String toDate)? onSelectDate;

  @override
  State<AcnooTopbarFilter> createState() => _AcnooTopbarFilterState();
}

class _AcnooTopbarFilterState extends State<AcnooTopbarFilter> {
  late String _fromDate;
  late String _toDate;

  late String? _selectedFilter;
  List<String> _filters = [
    "Daily",
    "Weekly",
    "Monthly",
    "Yearly",
    "Custom",
  ];

  Future<void> selectDateRange(BuildContext context) async {
    var _selectedRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2021),
      lastDate: DateTime.now(),
      builder: (BuildContext context, Widget? child) => Theme(
        data: ThemeData.light().copyWith(
          appBarTheme: AppBarTheme(color: AcnooAppColors.kPrimary),
        ),
        child: child!,
      ),
    );
    if (_selectedRange == null) return;
    _selectedFilter = 'Custom';
    _fromDate = DateFormat('dd/MM/yyyy').format(_selectedRange.start);
    _toDate = DateFormat('dd/MM/yyyy').format(_selectedRange.end);

    updateFilter(fromDate: _fromDate, toDate: _toDate);

    widget.onSelectDate?.call(_fromDate, _toDate);
    setState(() {});
  }

  void _setDateRange(DateTime start, DateTime end) {
    _fromDate = DateFormat('dd/MM/yyyy').format(start);
    _toDate = DateFormat('dd/MM/yyyy').format(end);

    widget.onSelectDate?.call(_fromDate, _toDate);
  }

  // Set Frequency By Date
  void selectFilter(String? value) async {
    {
      if (_selectedFilter == null) return;
      _selectedFilter = value;

      switch (_selectedFilter) {
        case 'Daily':
          _setDateRange(DateTime.now(), DateTime.now());
          break;

        case 'Weekly':
          _setDateRange(
              DateTime.now().subtract(Duration(days: 6)), DateTime.now());
          break;

        case 'Monthly':
          _setDateRange(DateTime(DateTime.now().year, DateTime.now().month, 1),
              DateTime.now());
          break;

        case 'Yearly':
          _setDateRange(DateTime(DateTime.now().year, DateTime.january, 1),
              DateTime.now());
          break;

        case 'Custom':
          await selectDateRange(context);
          break;

        default:
          _setDateRange(DateTime.now(), DateTime.now());
      }

      setState(() {});
    }
  }

  void updateFilter({
    required String fromDate,
    required String toDate,
  }) {
    var parsedFromDate = DateTime.tryParse(fromDate);
    var parsedToDate = DateTime.tryParse(toDate);

    if (parsedFromDate == null || parsedToDate == null) return;

    var now = DateTime.now();
    var today = DateTime(now.year, now.month, now.day);
    var sixDaysAgo = today.subtract(const Duration(days: 6));

    if (parsedFromDate == today && parsedToDate == now) {
      _selectedFilter = _filters[0];
    } else if (parsedFromDate == sixDaysAgo && parsedToDate == today) {
      _selectedFilter = _filters[1];
    }

    setState(() {});
  }

  @override
  void initState() {
    _fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    _toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    _selectedFilter = _filters.first;
    widget.onSelectDate?.call(_fromDate, _toDate);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final _size = constraints.biggest;

        return Container(
          height: 50.fWidth(_size),
          padding: EdgeInsets.symmetric(horizontal: 20.fWidth(_size)),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AcnooAppColors.kLine, width: 1.2),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                flex: 8,
                child: Row(
                  children: [
                    Flexible(
                      child: Icon(
                        IconlyLight.calendar,
                        size: 20.fWidth(_size),
                        color: AcnooAppColors.kPrimary,
                      ),
                    ),
                    Flexible(child: Gap(8.fWidth(_size))),
                    Text.rich(
                      TextSpan(
                        text: _fromDate,
                        children: [
                          TextSpan(
                            text: '  To  ',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.fWidth(_size),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          TextSpan(
                            text: _toDate,
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => selectDateRange(context),
                          )
                        ],
                        recognizer: TapGestureRecognizer()
                          ..onTap = () => selectDateRange(context),
                      ),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.fWidth(_size),
                      ),
                    )
                  ],
                ),
              ),
              VerticalDivider(
                color: AcnooAppColors.kParagraphColor,
                width: 2.5,
                indent: 50 / 5,
                endIndent: 50 / 5,
              ),
              Flexible(
                flex: 4,
                child: DropdownButton2(
                  underline: SizedBox.shrink(),
                  style: AcnooDropdownStyle.textStyle.copyWith(
                    fontSize: 14.fWidth(_size),
                    color: AcnooAppColors.kParagraphColor,
                  ),
                  buttonStyleData: ButtonStyleData(
                    height: 50.fWidth(_size),
                    padding: EdgeInsets.zero,
                  ),
                  isDense: true,
                  iconStyleData: IconStyleData(
                    icon: Icon(UniconsLine.angle_down),
                    iconEnabledColor: AcnooAppColors.kPrimary,
                    iconSize: 20.fWidth(_size),
                  ),
                  value: _selectedFilter,
                  items: _filters
                      .map((filter) => DropdownMenuItem(
                            child: Text(filter),
                            value: filter,
                          ))
                      .toList(),
                  onChanged: selectFilter,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

extension __ResponsiveValues on num {
  double fWidth(Size screenSize) {
    final _widthFactor = screenSize.width / 414;

    return this * _widthFactor;
  }

  double fHeight(Size screenSize) {
    var _sizeDiff = 896 / 414;
    print(_sizeDiff);

    return (this * _sizeDiff);
  }
}
