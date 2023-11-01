import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../widgets/constants.dart';

class SelectOperatorBottomSheet extends StatelessWidget {
  const SelectOperatorBottomSheet({Key? key, this.ontap}) : super(key: key);
  final Function(MapEntry<String, String> value)? ontap;

  @override
  Widget build(BuildContext context) {
    Map<String, String> operators = {
      'Airtel': 'assets/images/mobile_operators/airtel_logo.png',
      'Banglalink': 'assets/images/mobile_operators/banglalink_logo.png',
      'Grameenphone': 'assets/images/mobile_operators/grameenphone_logo.png',
      'Robi': 'assets/images/mobile_operators/robi_logo.png',
      'Teletalk': 'assets/images/mobile_operators/teletalk_logo.png',
    };
    return Column(
      children: [
        Container(
          padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: AcnooAppColors.kLine,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Select The Current Operator',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 16.spMax,
                  fontWeight: FontWeight.w500,
                ),
              ),
              InkWell(
                onTap: () => Get.close(1),
                child: Icon(Icons.close),
              ),
            ],
          ),
        ),
        GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            childAspectRatio: 1 / 1,
            crossAxisCount: 3,
            mainAxisSpacing: 16.h,
            crossAxisSpacing: 16.w,
          ),
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
          shrinkWrap: true,
          itemCount: operators.length,
          itemBuilder: (context, index) => InkWell(
            onTap: () {
              if (ontap != null) {
                ontap!(operators.entries.toList()[index]);
              }
            },
            child: Container(
              padding: REdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AcnooAppColors.kWhite,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.10),
                    blurRadius: 2.5,
                    spreadRadius: 0.5,
                  ),
                ],
              ),
              child: Image.asset(
                operators.values.toList()[index],
              ),
            ),
          ),
        )
      ],
    );
  }
}
