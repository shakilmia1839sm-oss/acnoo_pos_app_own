import 'package:flutter/cupertino.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../widgets/constants.dart';

class OverviewContainer extends StatelessWidget {
  const OverviewContainer({
    super.key,
    this.bgColor,
    required this.amount,
    required this.title,
    this.showCurrency = true,
  });

  final Color? bgColor;
  final num amount;
  final String title;
  final bool showCurrency;

  @override
  Widget build(BuildContext context) {
    //Number formatter
    String formatAmount(num amount) =>
        NumberFormat('#,###,###,###,###.##').format(amount);

    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          constraints: constraints,
          padding: REdgeInsets.symmetric(vertical: 8),
          alignment: Alignment.center,
          decoration: ShapeDecoration(
            color: bgColor ?? const Color(0xffEFDDFF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                showCurrency
                    ? "${AcnooUtils.businessCurrency}${formatAmount(amount)}"
                    : "$amount",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 16.spMax,
                ),
              ),
              const RSizedBox(height: 4),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 14.spMax,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
