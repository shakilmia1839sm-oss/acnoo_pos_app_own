import 'dart:async';

import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../services/language/lang_keys.dart';
import '../constants.dart';

class AcnooSearchInputField extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final InputDecoration? decoration;
  final Duration? debounceTime;
  final TextEditingController? controller;

  final void Function()? onFilterTap;
  final bool showFilterSuffix;
  AcnooSearchInputField({
    super.key,
    this.onChanged,
    this.decoration,
    this.debounceTime = const Duration(milliseconds: 350),
    this.controller,
    this.onFilterTap,
    this.showFilterSuffix = true,
  });

  @override
  _AcnooSearchInputFieldState createState() => _AcnooSearchInputFieldState();
}

class _AcnooSearchInputFieldState extends State<AcnooSearchInputField> {
  Timer? _timer;

  @override
  void initState() {
    if (widget.controller != null) {
      widget.controller!.addListener(() {
        _timer?.cancel();
        _timer = Timer(
          widget.debounceTime ?? const Duration(milliseconds: 350),
          () => widget.onChanged?.call(widget.controller!.text),
        );
      });
    }
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      decoration:
          (widget.decoration ?? AcnooInputDecoration.kSearchTextField).copyWith(
        prefixIcon: Icon(FeatherIcons.search, size: 24),
        hintText: LangKeys.searchHere.tr,
        suffixIcon: widget.showFilterSuffix
            ? InkWell(
                onTap: widget.onFilterTap,
                child: _buildFilterButton(),
              )
            : null,
      ),
      onChanged: (value) {},
    );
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
