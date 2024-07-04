import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../core/helpers/extensions.dart';
import '../../../services/language/lang_keys.dart';
import '../constants.dart';

class AcnooTopbarFilter extends StatefulWidget {
  const AcnooTopbarFilter({
    super.key,
    this.onSelectDate,
    this.selectedFilter = LangKeys.daily,
  });

  final void Function(String fromDate, String toDate)? onSelectDate;
  final selectedFilter;

  @override
  State<AcnooTopbarFilter> createState() => _AcnooTopbarFilterState();
}

class _AcnooTopbarFilterState extends State<AcnooTopbarFilter> {
  late String _fromDate;
  late String _toDate;

  late String? _selectedFilter;
  List<String> _filters = [
    LangKeys.daily.tr,
    LangKeys.weekly.tr,
    LangKeys.monthly.tr,
    LangKeys.yearly.tr,
    LangKeys.custom.tr,
  ];

  Future<void> selectDateRange(BuildContext context, bool isFromDate) async {
    final _pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1999),
      lastDate: DateTime.now().add(const Duration(days: 1460)),
      helpText: '${isFromDate ? "From" : "To"} Date',
    );

    if (_pickedDate == null) return;
    final _formatedDate = DateFormat('dd/MM/yyyy').format(_pickedDate);

    setState(() {
      isFromDate ? (_fromDate = _formatedDate) : (_toDate = _formatedDate);
      updateFilter(fromDate: _fromDate, toDate: _toDate);
      widget.onSelectDate?.call(_fromDate, _toDate);
    });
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
        case LangKeys.daily:
          _setDateRange(DateTime.now(), DateTime.now());
          break;

        case LangKeys.weekly:
          _setDateRange(
              DateTime.now().subtract(Duration(days: 6)), DateTime.now());
          break;

        case LangKeys.monthly:
          _setDateRange(DateTime(DateTime.now().year, DateTime.now().month, 1),
              DateTime.now());
          break;

        case LangKeys.yearly:
          _setDateRange(DateTime(DateTime.now().year, DateTime.january, 1),
              DateTime.now());
          break;

        case LangKeys.custom:
          await selectDateRange(context, true);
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
    final parsedFromDate = DateTime.tryParse(
      fromDate.replaceAll(RegExp(r'[/-\s]'), ''),
    );
    final parsedToDate = DateTime.tryParse(
      toDate.replaceAll(RegExp(r'[/-\s]'), ''),
    );

    if (parsedFromDate == null || parsedToDate == null) return;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final sixDaysAgo = today.subtract(const Duration(days: 6));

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
    _selectedFilter = widget.selectedFilter;
    selectFilter(_selectedFilter);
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
                        children: [
                          TextSpan(
                            text: _fromDate,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.fWidth(_size),
                              fontWeight: FontWeight.w500,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => selectDateRange(context, true),
                          ),
                          TextSpan(
                            text: '  ${LangKeys.to.tr}  ',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.fWidth(_size),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          TextSpan(
                            text: _toDate,
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => selectDateRange(context, false),
                          )
                        ],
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
