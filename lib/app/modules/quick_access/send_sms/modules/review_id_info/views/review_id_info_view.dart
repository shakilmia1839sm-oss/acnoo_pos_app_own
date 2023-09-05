import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/review_id_info_controller.dart';

class ReviewIdInfoView extends GetView<ReviewIdInfoController> {
  const ReviewIdInfoView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Review Information')),
      bottomNavigationBar: Container(
        color: AcnooAppColors.kWhite,
        padding: REdgeInsets.fromLTRB(24, 16, 24, 24),
        child: TextButton(
            onPressed: () {
              Get.dialog(
                ShowSuccess(),
                barrierDismissible: false,
              );
            },
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text('Submit')),
      ),
      body: AcnooScaffoldContainer(
          child: Padding(
        padding: EdgeInsets.fromLTRB(24, 24, 0, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personal Information',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 18.spMax,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16.h),
            Row(children: [
              Expanded(
                flex: 1,
                child: Text('Name',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
              Text(':',
                  style: AcnooTextStyle.kSubtitleText
                      .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              SizedBox(width: 20.w),
              Expanded(
                flex: 2,
                child: Text('Alfred Molina',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
            ]),
            SizedBox(height: 16.h),
            Row(children: [
              Expanded(
                flex: 1,
                child: Text('Date of Birth',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
              Text(':',
                  style: AcnooTextStyle.kSubtitleText
                      .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              SizedBox(width: 20.w),
              Expanded(
                flex: 2,
                child: Text('25 Nov 1958',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
            ]),
            SizedBox(height: 16.h),
            Row(children: [
              Expanded(
                flex: 1,
                child: Text('NID Number',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
              Text(':',
                  style: AcnooTextStyle.kSubtitleText
                      .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              SizedBox(width: 20.w),
              Expanded(
                flex: 2,
                child: Text('2610413965404',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
            ]),
            SizedBox(height: 16.h),
            Row(children: [
              Expanded(
                flex: 1,
                child: Text('Father’s Name',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
              Text(':',
                  style: AcnooTextStyle.kSubtitleText
                      .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              SizedBox(width: 20.w),
              Expanded(
                flex: 2,
                child: Text('Jenny Wilson',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
            ]),
            SizedBox(height: 16.h),
            Row(children: [
              Expanded(
                flex: 1,
                child: Text('Mother’s Name',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
              Text(':',
                  style: AcnooTextStyle.kSubtitleText
                      .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              SizedBox(width: 20.w),
              Expanded(
                flex: 2,
                child: Text('Kristin Watson',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
            ]),
            SizedBox(height: 16.h),
            Row(children: [
              Expanded(
                flex: 1,
                child: Text('Address',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
              Text(':',
                  style: AcnooTextStyle.kSubtitleText
                      .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              SizedBox(width: 20.w),
              Expanded(
                flex: 2,
                child: SizedBox(
                  child: Text('23 Willow Way, Bletchley, MK2',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.sp, color: AcnooAppColors.k03)),
                ),
              ),
            ]),
            SizedBox(height: 16.h),
            Row(children: [
              Expanded(
                flex: 1,
                child: Text('Blood Group',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
              Text(':',
                  style: AcnooTextStyle.kSubtitleText
                      .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              SizedBox(width: 20.w),
              Expanded(
                flex: 2,
                child: Text('O+',
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03)),
              ),
            ]),
            SizedBox(height: 16.h),
          ],
        ),
      )),
    );
  }
}

class ShowSuccess extends GetView<ReviewIdInfoController> {
  const ShowSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      insetPadding: REdgeInsets.all(24),
      child: Padding(
        padding: REdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 80.h,
              width: 80.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/acnoo_assets/success.png'),
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Text('NID Verify Successful !',
                style: AcnooTextStyle.kHeadingText
                    .copyWith(fontSize: 20.sp, color: AcnooAppColors.k02)),
            SizedBox(height: 8.h),
            Text(
              'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Euismod',
              textAlign: TextAlign.center,
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03),
            ),
            SizedBox(height: 32.h),
            TextButton(
              onPressed: () async => controller.saveIDSettings().then(
                    (value) => Get.offAllNamed('/home'),
                  ),
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text('Done'),
            )
          ],
        ),
      ),
    );
  }
}
