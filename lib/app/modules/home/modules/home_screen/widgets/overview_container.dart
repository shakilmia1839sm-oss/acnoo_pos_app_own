import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../widgets/constants.dart';

class OverviewContainer extends StatelessWidget {
  const OverviewContainer({
    Key? key,
    this.bgColor,
    required this.amount,
    required this.title,
    this.showDollaSign = true,
  }) : super(key: key);

  final Color? bgColor;
  final int amount;
  final String title;
  final bool showDollaSign;

  @override
  Widget build(BuildContext context) {
    //Number formatter
    String formatAmount(int amount) =>
        NumberFormat('#,###,###,###,###').format(amount);

    return Container(
      height: 72.h,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: ShapeDecoration(
          color: bgColor ?? const Color(0xffEFDDFF),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r))),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            showDollaSign ? "\$${formatAmount(amount)}" : "$amount",
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 16.spMax,
            ),
          ),
          RSizedBox(height: 8),
          Text(
            title,
            style: AcnooTextStyle.kSubtitleText.copyWith(
              fontSize: 14.spMax,
            ),
          ),
        ],
      ),
    );
  }
}
