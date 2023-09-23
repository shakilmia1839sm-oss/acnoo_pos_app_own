import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/congratulation_controller.dart';

class CongratulationView extends GetView<CongratulationController> {
  const CongratulationView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(),
      //Continue button
      bottomNavigationBar: Container(
        color: AcnooAppColors.kWhite,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: TextButton(
          onPressed: () => controller.goToHome(),
          style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
              textStyle: MaterialStateProperty.all(
                  TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold))),
          child: Text('Continue'),
        ),
      ),
      body: AcnooScaffoldContainer(
        child: Padding(
          padding: REdgeInsets.fromLTRB(44, 87, 44, 0),
          child: Column(
            children: [
              Container(
                height: 270.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                        "assets/images/acnoo_assets/congratulation.png"),
                  ),
                ),
              ),
              RSizedBox(height: 46),
              Text('Congratulations',
                  style: AcnooTextStyle.kHeadingText
                      .copyWith(color: AcnooAppColors.k02)),
              RSizedBox(height: 16),
              Text(
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris cras',
                  textAlign: TextAlign.center,
                  style: AcnooTextStyle.kSubtitleText),
            ],
          ),
        ),
      ),
    );
  }
}
