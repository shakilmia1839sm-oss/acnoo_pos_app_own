import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_rx/get_rx.dart';

import '../constants.dart';

class AcnooSearchInputField extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final Duration? debounceTime;

  AcnooSearchInputField({
    Key? key,
    this.onChanged,
    this.debounceTime,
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
}
