import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../services/language/lang_keys.dart';
import '../constants.dart';

class AcnooDropdownSuffix<T> extends StatefulWidget {
  const AcnooDropdownSuffix({
    super.key,
    required this.items,
    this.value,
    this.onChanged,
  });

  final T? value;
  final List<DropdownMenuItem<T>> items;
  final void Function(T? value)? onChanged;

  @override
  State<AcnooDropdownSuffix<T>> createState() => _AcnooDropdownSuffixState<T>();
}

class _AcnooDropdownSuffixState<T> extends State<AcnooDropdownSuffix<T>> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constrains) {
      return Container(
        constraints: constrains,
        child: DropdownButton2<T>(
          underline: SizedBox(),
          style: AcnooTextStyle.kSubtitleText.copyWith(
            color: AcnooAppColors.kParagraphColor,
            fontSize: 12,
            overflow: TextOverflow.ellipsis,
          ),
          customButton: Container(
            decoration: BoxDecoration(
              color: AcnooAppColors.k03.withOpacity(0.10),
              borderRadius: BorderRadius.circular(4),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: DropdownMenuItem(
                    child: widget.items.firstWhereOrNull(
                          (element) => element.value == widget.value,
                        ) ??
                        Text(LangKeys.selectOne.tr),
                  ),
                ),
                Icon(UniconsLine.angle_down),
              ],
            ),
          ),
          isExpanded: true,
          value: widget.value,
          items: widget.items,
          onChanged: widget.onChanged,
        ),
      );
    });
  }
}
