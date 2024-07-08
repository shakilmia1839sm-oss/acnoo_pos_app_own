import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/my_profile_controller.dart';

class MyProfileView extends StatelessWidget {
  const MyProfileView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<MyProfileController>(
      init: MyProfileController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text(LangKeys.myProfile.tr)),

        //Next / Use Acnoo POS Button
        bottomNavigationBar: Container(
          color: AcnooAppColors.kWhite,
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: TextButton(
            onPressed: () async =>
                await Get.toNamed('/edit-profile', arguments: {
              "userInfo": controller.userInfoRepo.userInfo,
            })?.then(
              (value) => controller.update(),
            ),
            style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                textStyle: MaterialStateProperty.all(
                    TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold))),
            child: Text(LangKeys.editProfile.tr),
          ),
        ),

        body: AcnooScaffoldContainer(
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : Padding(
                  padding: REdgeInsets.fromLTRB(24, 30, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //Profile Picture & User name
                      Center(
                        child: Column(
                          children: [
                            //Profile Picture
                            Container(
                              height: 100.h,
                              width: 100.w,
                              alignment: Alignment.bottomRight,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: AcnooAppColors.kPrimary, width: 2),
                                image: controller.userInfo.value.image!
                                        .split('storage/')
                                        .join('')
                                        .isNotEmpty
                                    ? DecorationImage(
                                        fit: BoxFit.cover,
                                        image: NetworkImage(
                                          controller.apiConfig.imageBaseUrl +
                                              controller.userInfoRepo.userInfo!
                                                  .image!,
                                        ),
                                      )
                                    : DecorationImage(
                                        fit: BoxFit.cover,
                                        image: AssetImage(
                                          'assets/images/acnoo_assets/blank_avatar.png',
                                        ),
                                      ),
                              ),
                              // child: Stack(
                              //   children: [
                              //     Positioned(
                              //       bottom: -7,
                              //       right: -7,
                              //       child: IconButton(
                              //         onPressed: () => controller.selectImage(),
                              //         color: AcnooAppColors.kWhite,
                              //         icon: Container(
                              //           alignment: Alignment.center,
                              //           decoration: ShapeDecoration(
                              //               shadows: [
                              //                 BoxShadow(
                              //                     color: Colors.grey
                              //                         .withOpacity(0.5),
                              //                     offset:
                              //                         const Offset(0.3, 0.5))
                              //               ],
                              //               shape: CircleBorder(
                              //                   side: BorderSide(
                              //                       color:
                              //                           AcnooAppColors.kWhite,
                              //                       width: 2)),
                              //               color: AcnooAppColors.kPrimary),
                              //           child: Icon(UniconsLine.camera),
                              //         ),
                              //       ),
                              //     )
                              //   ],
                              // ),
                            ),

                            RSizedBox(height: 8),
                            Text(
                              controller
                                      .userInfo.value.business?.name ??
                                  '',
                              style: AcnooTextStyle.kHeadingText
                                  .copyWith(fontSize: 20.sp),
                            )
                          ],
                        ),
                      ),

                      RSizedBox(height: 24),

                      //Business Name
                      Text(
                        LangKeys.companyAndBusinessName.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.sp, color: AcnooAppColors.k03),
                      ),
                      RSizedBox(height: 2),
                      Text(
                        controller.userInfo.value.business?.name ?? '',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(color: AcnooAppColors.k02),
                      ),
                      RSizedBox(height: 16),

                      //Business Category
                      Text(
                        LangKeys.businessCategory.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.sp, color: AcnooAppColors.k03),
                      ),
                      RSizedBox(height: 2),
                      Text(
                        controller.userInfo.value.business
                                ?.businessCategory?.name ??
                            '',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(color: AcnooAppColors.k02),
                      ),
                      RSizedBox(height: 16),

                      //Business Email
                      Text(
                        LangKeys.email.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.sp, color: AcnooAppColors.k03),
                      ),
                      RSizedBox(height: 2),
                      Text(
                        controller.userInfo.value.email ?? '',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(color: AcnooAppColors.k02),
                      ),
                      RSizedBox(height: 16),

                      //Phone Number
                      Text(
                        LangKeys.phoneNumber.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.sp, color: AcnooAppColors.k03),
                      ),
                      RSizedBox(height: 2),
                      Text(
                        controller.userInfo.value.phone ?? '',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(color: AcnooAppColors.k02),
                      ),
                      RSizedBox(height: 16),

                      //Language
                      Text(
                        LangKeys.language.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 14.sp, color: AcnooAppColors.k03),
                      ),
                      RSizedBox(height: 2),
                      Text(
                        controller.userInfo.value.lang ?? '',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(color: AcnooAppColors.k02),
                      ),
                      RSizedBox(height: 16),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
