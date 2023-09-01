import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/scan_id_controller.dart';

class ScanIdView extends GetView<ScanIdController> {
  const ScanIdView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan Card')),
      body: AcnooScaffoldContainer(
        child: Column(
          children: [
            Padding(
              padding: REdgeInsets.fromLTRB(24, 24, 24, 0),
              child: Container(
                  height: 478.h,
                  width: 366.w,
                  decoration: BoxDecoration(
                      color: AcnooAppColors.kbg,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(10))),
            ),
            SizedBox(height: 32.h),
            Expanded(
              child: Container(
                padding: REdgeInsets.fromLTRB(28, 24, 28, 50),
                width: ScreenUtil().screenWidth,
                decoration: const BoxDecoration(
                    color: AcnooAppColors.kbg2,
                    shape: BoxShape.rectangle,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(30))),
                child: Column(
                  children: [
                    Text('Place your font side of your \ncard on the box',
                        textAlign: TextAlign.center,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.sp, color: AcnooAppColors.k03)),
                    SizedBox(height: 40.h),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularPercentIndicator(
                          circularStrokeCap: CircularStrokeCap.round,
                          backgroundColor: AcnooAppColors.kbg,
                          radius: 40,
                          percent: 0.75,
                          progressColor: AcnooAppColors.kPrimary,
                        ),
                        CircleAvatar(
                          radius: 32,
                          backgroundColor: AcnooAppColors.kPrimary,
                          foregroundColor: AcnooAppColors.kWhite,
                          child: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              MdiIcons.scanHelper,
                              size: 22.sp,
                              color: AcnooAppColors.kWhite,
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
