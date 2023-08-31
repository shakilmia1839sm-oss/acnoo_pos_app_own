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
            onPressed: () => Get.toNamed('/review-id-info'),
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text('Submit')),
      ),
      body: AcnooScaffoldContainer(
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
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AcnooAppColors.kLine,
                        ),
                      ),
                      child: Column(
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
                            style: AcnooTextStyle.kSubtitleText.copyWith(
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
                        onTap: () => Get.toNamed('/scan-id'),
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
                                'Scan Id',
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
                        border: Border.all(
                          color: AcnooAppColors.kLine,
                        ),
                      ),
                      child: Column(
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
                            style: AcnooTextStyle.kSubtitleText.copyWith(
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
                        onTap: () => Get.toNamed('/scan-id'),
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
                                'Scan Id',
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
    );
  }
}
