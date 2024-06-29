import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../constants.dart';

class AcnooDateFilterDropdown extends StatefulWidget {
  const AcnooDateFilterDropdown({
    super.key,
    required this.onChanged,
  });

  final void Function({String? fromDate, String? toDate}) onChanged;

  @override
  State<AcnooDateFilterDropdown> createState() =>
      _AcnooDateFilterDropdownState();
}

class _AcnooDateFilterDropdownState extends State<AcnooDateFilterDropdown> {
  List<String> filters = [
    LangKeys.daily.tr,
    LangKeys.weekly.tr,
    LangKeys.monthly.tr,
    LangKeys.yearly.tr,
    LangKeys.custom.tr,
  ];
  String? _selectedFilter;
  DateTime _fromDate = DateTime.now();
  DateTime _toDate = DateTime.now();

  void _setDateRange(DateTime start, DateTime end) {
    _fromDate = start;
    _toDate = end;
  }

  Future<void> _setCustomDateRange() async {
    var dateRange = await showDateRangePicker(
      context: context,
      firstDate: DateTime.now().subtract(Duration(days: 365)),
      lastDate: DateTime.now(),
      cancelText: LangKeys.cancel.tr,
      confirmText: LangKeys.select.tr,
      builder: (context, child) => Theme(
        data: ThemeData.light(),
        child: child!,
      ),
    );

    if (dateRange != null) {
      _setDateRange(dateRange.start, dateRange.end);
    }
  }

  @override
  void initState() {
    super.initState();

    _selectedFilter = filters.first;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButton2(
      underline: SizedBox(),
      style: AcnooTextStyle.kSubtitleText.copyWith(
        fontSize: 12.spMax,
        color: AcnooAppColors.k02,
      ),
      customButton: Container(
        padding: REdgeInsets.symmetric(horizontal: 12, vertical: 4),
        height: double.maxFinite,
        decoration: BoxDecoration(
          border: Border.all(
            color: AcnooAppColors.kLine,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          children: [
            Text(
              _selectedFilter ?? '',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12.spMax,
                fontWeight: FontWeight.w500,
                color: AcnooAppColors.kWhite,
              ),
            ),
            const Gap(6),
            Icon(
              UniconsLine.angle_down,
              size: 16.sp,
              color: AcnooAppColors.kWhite,
            ),
          ],
        ),
      ),
      dropdownStyleData: DropdownStyleData(width: 100.w),
      items: filters
          .map(
            (e) => DropdownMenuItem(
              child: Text(e),
              value: e,
            ),
          )
          .toList(),
      onChanged: (value) async {
        _selectedFilter = value;

        if (_selectedFilter == null) return;

        switch (_selectedFilter) {
          case LangKeys.daily:
            _setDateRange(DateTime.now(), DateTime.now());
            break;

          case LangKeys.weekly:
            _setDateRange(
                DateTime.now().subtract(Duration(days: 6)), DateTime.now());
            break;

          case LangKeys.monthly:
            _setDateRange(
                DateTime(DateTime.now().year, DateTime.now().month, 1),
                DateTime.now());
            break;

          case LangKeys.yearly:
            _setDateRange(DateTime(DateTime.now().year, DateTime.january, 1),
                DateTime.now());
            break;

          case LangKeys.custom:
            await _setCustomDateRange();
            break;

          default:
            _setDateRange(DateTime.now(), DateTime.now());
        }

        var formattedFromDate = DateFormat('dd/MM/yyyy').format(_fromDate);
        var formattedToDate = DateFormat('dd/MM/yyyy').format(_toDate);

        widget.onChanged(fromDate: formattedFromDate, toDate: formattedToDate);

        setState(() {});
      },
    );
  }
}
