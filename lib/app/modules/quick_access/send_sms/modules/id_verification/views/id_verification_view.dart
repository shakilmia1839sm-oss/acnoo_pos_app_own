import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/constants.dart';
import '../controllers/id_verification_controller.dart';

class IdVerificationView extends GetView<IdVerificationController> {
  const IdVerificationView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Document ID')),
      bottomNavigationBar: Container(
        color: AcnooAppColors.kWhite,
        padding: REdgeInsets.fromLTRB(24, 16, 24, 24),
        child: TextButton(
            onPressed: () => controller.saveIDSettings().then(
                  (value) {
                    if (controller.frontSide.value != null &&
                        controller.backSide.value != null) {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) => ShowStatus(
                          onTap: () => Get.offAllNamed('/home'),
                        ),
                      );
                    } else {
                      showScaffoldToast(
                          context: context,
                          message: 'Please upload both side of your NID Card');
                    }
                  },
                ),
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text('Submit')),
      ),
      body: GetBuilder<IdVerificationController>(
        init: IdVerificationController(),
        builder: (controller) => AcnooScaffoldContainer(
          child: Padding(
            padding: REdgeInsets.fromLTRB(24, 24, 24, 0),
            child: Column(
              children: [
                //--------Scan ID Front--------//
                Container(
                  height: 255.h,
                  child: Stack(
                    children: [
                      Container(
                        height: 231.h,
                        padding: REdgeInsets.fromLTRB(64, 24, 64, 0),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AcnooAppColors.kLine),
                          image: controller.frontSide.value != null
                              ? DecorationImage(
                                  fit: BoxFit.cover,
                                  image: FileImage(controller.frontSide.value!),
                                )
                              : null,
                        ),
                        child: controller.frontSide.value != null
                            ? null
                            : Column(
                                children: [
                                  Image.asset(
                                    'assets/images/acnoo_assets/id_front.png',
                                    width: 60.w,
                                    fit: BoxFit.fitWidth,
                                  ),
                                  SizedBox(height: 20.h),
                                  Text(
                                    "Front side",
                                    style: AcnooTextStyle.kHeadingText.copyWith(
                                      fontSize: 20.sp,
                                      color: AcnooAppColors.k02,
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    "Take an identity card to check your information",
                                    textAlign: TextAlign.center,
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 16.sp,
                                      color: AcnooAppColors.k03,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: InkWell(
                          onTap: () => Get.dialog(
                            AcnooImagePickerPopup(
                              galleryImage: () => controller.pickNidImage(
                                  isFront: true, isCamera: false),
                              cameraImage: () => controller.pickNidImage(
                                  isFront: true, isCamera: true),
                            ),
                          ),
                          child: Container(
                            height: 48.h,
                            width: 132.w,
                            alignment: Alignment.center,
                            padding: REdgeInsets.symmetric(
                                horizontal: 20, vertical: 14),
                            decoration: BoxDecoration(
                              color: AcnooAppColors.kPrimary,
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  MdiIcons.scanHelper,
                                  size: 16.sp,
                                  color: AcnooAppColors.kWhite,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  controller.backSide.value != null
                                      ? 'Retake'
                                      : 'Scan Id',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 16.sp,
                                    color: AcnooAppColors.kWhite,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 55.h),
                //--------Scan ID Back--------//
                Container(
                  height: 255.h,
                  child: Stack(
                    children: [
                      Container(
                        height: 231.h,
                        padding: REdgeInsets.fromLTRB(64, 24, 64, 0),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AcnooAppColors.kLine),
                          image: controller.backSide.value != null
                              ? DecorationImage(
                                  fit: BoxFit.cover,
                                  image: FileImage(controller.backSide.value!),
                                )
                              : null,
                        ),
                        child: controller.backSide.value != null
                            ? null
                            : Column(
                                children: [
                                  Image.asset(
                                    'assets/images/acnoo_assets/id_back.png',
                                    width: 60.w,
                                    fit: BoxFit.fitWidth,
                                  ),
                                  SizedBox(height: 20.h),
                                  Text(
                                    "Back side",
                                    style: AcnooTextStyle.kHeadingText.copyWith(
                                      fontSize: 20.sp,
                                      color: AcnooAppColors.k02,
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    "Take an identity card to check your information",
                                    textAlign: TextAlign.center,
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 16.sp,
                                      color: AcnooAppColors.k03,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: InkWell(
                          onTap: () => Get.dialog(
                            AcnooImagePickerPopup(
                              galleryImage: () => controller.pickNidImage(
                                  isFront: false, isCamera: false),
                              cameraImage: () => controller.pickNidImage(
                                  isFront: false, isCamera: true),
                            ),
                          ),
                          child: Container(
                            height: 48.h,
                            width: 132.w,
                            alignment: Alignment.center,
                            padding: REdgeInsets.symmetric(
                                horizontal: 20, vertical: 14),
                            decoration: BoxDecoration(
                              color: AcnooAppColors.kPrimary,
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  MdiIcons.scanHelper,
                                  size: 16.sp,
                                  color: AcnooAppColors.kWhite,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  controller.backSide.value != null
                                      ? 'Retake'
                                      : 'Scan Id',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 16.sp,
                                    color: AcnooAppColors.kWhite,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ShowStatus extends StatelessWidget {
  const ShowStatus({Key? key, this.onTap}) : super(key: key);

  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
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
              onPressed: onTap,
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text('Done'),
            )
          ],
        ),
      ),
    );
  }
}
