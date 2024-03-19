import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../constants.dart';

class AcnooSearchInputField extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final InputDecoration? decoration;
  final Duration? debounceTime;

  final void Function()? onFilterTap;
  final bool showFilterSuffix;
  AcnooSearchInputField({
    super.key,
    this.onChanged,
    this.decoration,
    this.debounceTime = const Duration(milliseconds: 350),
    this.onFilterTap,
    this.showFilterSuffix = true,
  });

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
      (value) => widget.onChanged?.call(value),
      time: widget.debounceTime,
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration:
          (widget.decoration ?? AcnooInputDecoration.kSearchTextField).copyWith(
        prefixIcon: Icon(FeatherIcons.search, size: 24),
        hintText: 'Search here...',
        suffixIcon: widget.showFilterSuffix
            ? InkWell(
                onTap: widget.onFilterTap,
                child: _buildFilterButton(),
              )
            : null,
      ),
      onChanged: (value) => _text.value = value,
    );
  }

  @override
  void dispose() {
    _debounceWorker.dispose();
    super.dispose();
  }

  Widget _buildFilterButton() {
    return Container(
      margin: const EdgeInsets.all(4),
      width: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AcnooAppColors.kPrimary,
      ),
      child: Icon(
        MdiIcons.tuneVariant,
        color: AcnooAppColors.kWhite,
        size: 24,
      ),
    );
  }
}
