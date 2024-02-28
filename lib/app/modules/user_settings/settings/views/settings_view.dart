import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/settings_controller.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingsController>(
      init: SettingsController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text('Settings')),
        body: AcnooScaffoldContainer(
          child: Padding(
            padding: REdgeInsets.fromLTRB(24, 16, 24, 0),
            child: Column(
              children: [
                //Bank Account
                ListTile(
                    onTap: () => Get.toNamed('/bank-accounts'),
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                        foregroundColor: const Color(0xffF60000),
                        backgroundColor:
                            const Color(0xffF60000).withOpacity(0.1),
                        child: Icon(IconlyLight.wallet, size: 24.sp)),
                    title: Text('Bank Account',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.sp, color: AcnooAppColors.kMenuTitle)),
                    trailing: Icon(UniconsLine.angle_right, size: 24.sp)),
                SizedBox(height: 4.h),

                // TODO: Enable this for next verison
                /*
                //Notification
                ListTile(
                    onTap: () => Get.toNamed('/notification'),
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                        foregroundColor: const Color(0xff567DF4),
                        backgroundColor:
                            const Color(0xff567DF4).withOpacity(0.1),
                        child: Icon(FeatherIcons.user, size: 24.sp)),
                    title: Text('Notification',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.sp, color: AcnooAppColors.kMenuTitle)),
                    trailing: Icon(UniconsLine.angle_right, size: 24.sp)),
                SizedBox(height: 4.h),
                */
                //Language
                ListTile(
                    onTap: () => Get.toNamed('/languages'),
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                        foregroundColor: const Color(0xffFF722C),
                        backgroundColor:
                            const Color(0xffFF722C).withOpacity(0.1),
                        child: Icon(FeatherIcons.globe, size: 24.sp)),
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Language',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.sp,
                                color: AcnooAppColors.kMenuTitle)),
                        Text(
                          controller.selectedLanguage.value,
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.sp, color: AcnooAppColors.k03),
                        ),
                      ],
                    ),
                    trailing: Icon(UniconsLine.angle_right, size: 24.sp)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
