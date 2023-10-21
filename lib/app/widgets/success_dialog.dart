import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatusDialog extends StatelessWidget {
  const StatusDialog({Key? key, required this.message, this.actions})
      : super(key: key);
  final String message;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return AlertDialog.adaptive(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      insetPadding: REdgeInsets.all(24),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 80.h,
            width: 80.h,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/acnoo_assets/success_2.png'),
              ),
            ),
          ),
          RSizedBox.vertical(16),
          Text(
            message,
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 16.spMax,
              fontWeight: FontWeight.w500,
            ),
          )
        ],
      ),
      actions: actions,
    );
  }
}
