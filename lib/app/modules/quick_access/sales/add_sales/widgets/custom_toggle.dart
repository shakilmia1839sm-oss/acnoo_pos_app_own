import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../widgets/constants.dart';

class AcnooCustomToggle extends StatefulWidget {
  const AcnooCustomToggle({
    Key? key,
    required this.values,
    required this.selectedValue,
    required this.onValueChanged,
  }) : super(key: key);

  final List<String> values;
  final String selectedValue;
  final Function(String) onValueChanged;

  @override
  State<AcnooCustomToggle> createState() => _AcnooCustomToggleState();
}

class _AcnooCustomToggleState extends State<AcnooCustomToggle> {
  late String selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.selectedValue;
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AcnooAppColors.kWhite,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Container(
        margin: REdgeInsets.all(4),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AcnooAppColors.kLine,
          borderRadius: BorderRadius.circular(32),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: List.generate(
            widget.values.length,
            (index) => InkWell(
              onTap: () {
                setState(() => selectedValue = widget.values[index]);
                widget.onValueChanged(selectedValue);
              },
              child: Container(
                padding: REdgeInsets.symmetric(horizontal: 8, vertical: 1),
                decoration: BoxDecoration(
                  color: selectedValue == widget.values[index]
                      ? AcnooAppColors.kPrimary
                      : null,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Text(
                  widget.values[index],
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontWeight: FontWeight.w500,
                    color: selectedValue == widget.values[index]
                        ? AcnooAppColors.kWhite
                        : Color(0xff7D7D7D),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
