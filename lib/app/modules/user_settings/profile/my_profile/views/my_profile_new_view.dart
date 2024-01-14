import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/my_profile_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';

class MyProfileNewView extends StatelessWidget {
  const MyProfileNewView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MyProfileController>(
        init: MyProfileController(),
        builder: (controller) {
          return Scaffold(
            appBar: AppBar(title: Text('My Profile')),
            bottomNavigationBar: Container(
              color: AcnooAppColors.kWhite,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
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
                    TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                child: Text('Edit Profile'),
              ),
            ),
            body: AcnooScaffoldContainer(
              child: controller.isLoading.value
                  ? Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Profile Picture
                                Container(
                                  height: 100,
                                  width: 100,
                                  alignment: Alignment.bottomRight,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: AcnooAppColors.kPrimary,
                                        width: 2),
                                    image: (controller.userInfo.value.image
                                                ?.split('storage/')
                                                .join('')
                                                .isNotEmpty ??
                                            false)
                                        ? DecorationImage(
                                            fit: BoxFit.cover,
                                            image: NetworkImage(
                                              controller
                                                      .apiConfig.imageBaseUrl +
                                                  controller
                                                      .userInfo.value.image!,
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
                                const Gap(8),

                                // User profile Name
                                Text(
                                  controller.userInfo.value.business?.name ??
                                      '',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ),
                                )
                              ],
                            ),
                          ),
                          const Gap(24),
                          Text(
                            "Personal Information:",
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Gap(10),

                          // User Info
                          ...controller.userInfoMap.entries
                              .map(
                                (userInfo) => Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 4),
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: AcnooAppColors.kLine,
                                      ),
                                    ),
                                  ),
                                  child: AcnooInfoRow(
                                    title: userInfo.key,
                                    value: userInfo.value is DateTime
                                        ? DateFormat('dd/MM/yyyy')
                                            .format(userInfo.value)
                                        : userInfo.value?.toString() ?? '',
                                    width: MediaQuery.of(context).size.width /
                                        2.85,
                                    titleTextStyle:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 16,
                                      color: AcnooAppColors.kParagraphColor,
                                    ),
                                    valueTextStyle:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              )
                              .toList()
                        ],
                      ),
                    ),
            ),
          );
        });
  }
}
