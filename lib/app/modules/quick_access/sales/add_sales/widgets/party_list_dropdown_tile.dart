import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/constants.dart';

class PartiesListDropdownTile extends StatelessWidget {
  const PartiesListDropdownTile({
    Key? key,
    required this.fullName,
    this.phoneNumber,
    this.balance,
  }) : super(key: key);

  final String fullName;
  final String? phoneNumber;
  final double? balance;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fullName,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff1A1A1A),
                ),
              ),
              RSizedBox(height: 4),
              Text(
                phoneNumber ?? '',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: AcnooAppColors.k03,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                LangKeys.balance.tr,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.sp,
                  color: AcnooAppColors.k03,
                ),
              ),
              RSizedBox(height: 4),
              Text(
                "${AcnooUtils.businessCurrency}${balance}",
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 13.sp,
                  color:
                      balance! < 1000 ? AcnooAppColors.k05 : AcnooAppColors.k09,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
