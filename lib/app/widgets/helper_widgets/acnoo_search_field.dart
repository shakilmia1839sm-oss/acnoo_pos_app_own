import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../constants.dart';

class AcnooSearchInputField extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final Duration? debounceTime;

  final void Function()? onFilterTap;

  AcnooSearchInputField({
    Key? key,
    this.onChanged,
    this.debounceTime,
    this.onFilterTap,
  }) : super(key: key);

  @override
  _AcnooSearchInputFieldState createState() => _AcnooSearchInputFieldState();
}

class _AcnooSearchInputFieldState extends State<AcnooSearchInputField> {
  final _text = ''.obs;
  late Worker _debounceWorker;

  @override
  void initState() {
    super.initState();
    _debounceWorker = debounce(
      _text,
      (value) {
        widget.onChanged?.call(value);
      },
      time: widget.debounceTime ?? const Duration(milliseconds: 350),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: AcnooInputDecoration.kSearchTextField.copyWith(
        prefixIcon: Icon(FeatherIcons.search, size: 24.sp),
        hintText: 'Search here...',
        suffixIcon: InkWell(
          onTap: widget.onFilterTap,
          child: _buildFilterButton(),
        ),
      ),
      onChanged: (value) {
        _text.value = value;
      },
    );
  }

  @override
  void dispose() {
    _debounceWorker.dispose();
    super.dispose();
  }

  Widget _buildFilterButton() {
    return Container(
      margin: REdgeInsets.all(4),
      height: 44.h,
      width: 44.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AcnooAppColors.kPrimary,
      ),
      child: Icon(
        MdiIcons.tuneVariant,
        color: AcnooAppColors.kWhite,
        size: 24.sp,
      ),
    );
  }
}
