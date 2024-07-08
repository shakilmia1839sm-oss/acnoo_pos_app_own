import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/my_profile_controller.dart';

class MyProfileNewView extends StatelessWidget {
  const MyProfileNewView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MyProfileController>(
      init: MyProfileController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(title: Text(LangKeys.myProfile.tr)),
          bottomNavigationBar: Container(
            color: AcnooAppColors.kWhite,
            padding: REdgeInsets.fromLTRB(20, 12, 20, 16),
            child: TextButton(
              onPressed: () async =>
                  await Get.toNamed('/edit-profile', arguments: {
                "userInfo": controller.userInfo.value,
              })
                      ?.then((value) async =>
                          controller.setUserInfo(await controller.getUser()))
                      .then((value) => controller.update()),
              style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                textStyle: MaterialStateProperty.all(
                  TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
                ),
              ),
              child: Text(LangKeys.editProfile.tr),
            ),
          ),
          body: AcnooScaffoldContainer(
            child: controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: REdgeInsets.fromLTRB(20, 30, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Profile Picture
                              Container(
                                height: 100.w,
                                width: 100.w,
                                alignment: Alignment.bottomRight,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: AcnooAppColors.kPrimary, width: 2),
                                  image: (controller
                                              .userInfo.value.business?.image !=
                                          null)
                                      ? DecorationImage(
                                          fit: BoxFit.fitWidth,
                                          image: NetworkImage(
                                            controller.apiConfig.imageBaseUrl +
                                                controller.userInfo.value
                                                    .business!.image!,
                                          ),
                                        )
                                      : DecorationImage(
                                          fit: BoxFit.cover,
                                          image: AssetImage(
                                            'assets/images/acnoo_assets/blank_avatar.png',
                                          ),
                                        ),
                                ),
                              ),
                              const RSizedBox(height: 8),

                              // User profile Name
                              Text(
                                controller.userInfo.value.business?.name ??
                                    'N/A',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            ],
                          ),
                        ),
                        const RSizedBox(height: 24),
                        Text(
                          "${LangKeys.personalInformation.tr}:",
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const RSizedBox(height: 10),

                        // User Info
                        ...controller.userInfoMap.entries.map(
                          (userInfo) {
                            final _titleStyle =
                                AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.sp,
                              color: AcnooAppColors.kParagraphColor,
                            );
                            final _valueStyle =
                                AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.sp,
                            );
                            return Container(
                              margin: REdgeInsets.symmetric(vertical: 4),
                              padding: REdgeInsets.fromLTRB(0, 4, 0, 8),
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: AcnooAppColors.kLine,
                                  ),
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Flexible(
                                    flex: 5,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          userInfo.key,
                                          style: _titleStyle,
                                        ),
                                        Text(
                                          ' : ',
                                          style: _titleStyle,
                                        )
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 9,
                                    child: Text(
                                      switch (userInfo.value.runtimeType) {
                                        DateTime => DateFormat('dd/MM/yyyy')
                                            .format(userInfo.value),
                                        _ => userInfo.value ?? 'N/A',
                                      },
                                      style: _valueStyle,
                                    ),
                                  )
                                ],
                              ),
                            );
                          },
                        ).toList()
                      ],
                    ),
                  ),
          ),
        );
      },
    );
  }
}
