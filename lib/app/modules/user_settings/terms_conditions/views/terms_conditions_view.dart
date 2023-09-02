import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/terms_conditions_controller.dart';

class TermsConditionsView extends GetView<TermsConditionsController> {
  const TermsConditionsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Terms & Conditions')),
      body: AcnooScaffoldContainer(
        child: ListView.builder(
          padding: REdgeInsets.fromLTRB(24, 24, 27, 28),
          physics: BouncingScrollPhysics(),
          itemCount: controller.AcnooTandCInfo.length,
          itemBuilder: (context, index) {
            final AcnooTandCInfo = controller.AcnooTandCInfo[index];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    AcnooTandCInfo.title.contains('Acnoo')
                        ? AcnooTandCInfo.title
                        : "• " + AcnooTandCInfo.title,
                    style: AcnooTextStyle.kHeadingText
                        .copyWith(fontSize: 14.sp, color: AcnooAppColors.k02)),
                RSizedBox(height: 16),
                Text(
                  AcnooTandCInfo.description,
                  style: AcnooTextStyle.kSubtitleText
                      .copyWith(fontSize: 14.sp, color: AcnooAppColors.k03),
                ),
                RSizedBox(height: 24),
              ],
            );
          },
        ),
      ),
    );
  }
}
