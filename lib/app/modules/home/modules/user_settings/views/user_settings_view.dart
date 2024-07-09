import 'package:flutter/material.dart';

import 'package:feather_icons/feather_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/user_settings_controller.dart';

class UserSettingsView extends StatelessWidget {
  const UserSettingsView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    List<Map<String, dynamic>> settingsItems = [
      // TODO:Enable disabled features for next version
      {
        'title': LangKeys.myProfile.tr,
        'icon': FeatherIcons.user,
        'color': 0xff567DF4,
        'navigation': '/my-profile',
        'arguments': null,
      },
      {
        'title': LangKeys.yourPackage.tr,
        'icon': UniconsLine.gift,
        'color': 0xffFF722C,
        'navigation': '/your-package',
        'arguments': null,
      },
      {
        'title': LangKeys.dashBoard.tr,
        'icon': FeatherIcons.grid,
        'color': 0xffB218C9,
        'navigation': '/dashboard',
        'arguments': {'fromSettings': true},
      },
      /*
      {
        'title': 'Employee',
        'icon': FeatherIcons.users,
        'color': 0xff5D1BEA,
        'navigation': '/employee-management',
        'arguments': null,
      },
      */
      {
        'title': LangKeys.setting.tr,
        'icon': FeatherIcons.tool,
        'color': 0xff04D0F8,
        'navigation': '/settings',
        'arguments': null,
      },
      {
        'title': LangKeys.invoicePrint.tr,
        'icon': FeatherIcons.fileText,
        'color': 0xff567DF4,
        'navigation': '/invoice-print-setting',
        'arguments': {'fromTransaction': false},
      },
      {
        'title': LangKeys.invoicePrefix.tr,
        'icon': Icons.receipt_long,
        'color': 0xff9C00E5,
        'navigation': '/invoice-prefix',
        'arguments': {'fromTransaction': false},
      },
      /*
      {
        'title': 'Dark Theme',
        'icon': UniconsLine.brightness_half,
        'color': 0xffFF8243,
        'navigation': '',
        'arguments': null,
      },
      */
      {
        'title': LangKeys.tutorialAndFAQ.tr,
        'icon': IconlyLight.chat,
        'color': 0xff5D1BEA,
        'navigation': '/support-helpdesk',
        'arguments': null,
      },
      /*
      {
        'title': 'Feedback',
        'icon': IconlyLight.info_circle,
        'color': 0xff5D1BEA,
        'navigation': '/feedback-list',
        'arguments': null,
      },
      */
      {
        'title': LangKeys.termAndCondition.tr,
        'icon': FeatherIcons.helpCircle,
        'color': 0xffB218C9,
        'navigation': '/terms-conditions',
        'arguments': null,
      },
      {
        'title': LangKeys.aboutUs.tr,
        'icon': FeatherIcons.alertCircle,
        'color': 0xff04D0F8,
        'navigation': '/about-us',
        'arguments': null,
      },
      {
        'title': LangKeys.logOut.tr,
        'icon': FeatherIcons.logOut,
        'color': 0xffFF722C,
        'navigation': '',
        'arguments': null,
      },
    ];

    return GetBuilder<UserSettingsController>(
      init: UserSettingsController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
            leading: Padding(
              padding: REdgeInsets.only(left: _screenXPadding.w),
              child: Container(
                height: 40.h,
                width: 40.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AcnooAppColors.kPrimary, width: 2),
                  image:
                      controller.userInfoRepo.userInfo?.business?.image != null
                          ? DecorationImage(
                              fit: BoxFit.fitWidth,
                              image: NetworkImage(
                                controller.apiConfig.imageBaseUrl +
                                    (controller.userInfoRepo.userInfo?.business
                                            ?.image ??
                                        ''),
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
            ),
            titleSpacing: _screenXPadding.w,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.userInfoRepo.userInfo?.business?.name ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AcnooTextStyle.kHeadingText.copyWith(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  controller.userInfoRepo.userInfo?.business?.plan?.name ??
                      'N/A',
                  style: AcnooTextStyle.kSubtitleText,
                )
              ],
            )),
        body: AcnooScaffoldContainer(
          child: ListView(
            padding: REdgeInsets.symmetric(vertical: _screenYPadding),
            children: [
              //Nav Items
              ...settingsItems.map(
                (navItem) => ListTile(
                  onTap: () async => switch (navItem['title']) {
                    'Dark Theme' => print('Dark Theme'),
                    'Log Out' => controller.handleLogout(),
                    _ => await Get.toNamed(
                        navItem['navigation'],
                        arguments: navItem['arguments'],
                      )?.then((value) => controller.update())
                  },
                  leading: CircleAvatar(
                    foregroundColor: Color(navItem['color']),
                    backgroundColor: Color(navItem['color']).withOpacity(0.10),
                    radius: (36 / 2),
                    child: Icon(navItem['icon'], size: 22.spMax),
                  ),
                  title: Text(
                    navItem['title'],
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(fontSize: 16.spMax),
                  ),
                  trailing: switch (navItem['title']) {
                    'Dark Theme' => Obx(
                        () => AcnooSwitch.medium(
                          value: controller.isDarkMode.value,
                          onChanged: (value) {
                            controller.isDarkMode.value = value;
                            controller.isDarkMode.value
                                ? Get.changeThemeMode(ThemeMode.dark)
                                : Get.changeThemeMode(ThemeMode.light);
                          },
                        ),
                      ),
                    _ => Icon(UniconsLine.angle_right)
                  },
                ),
              ),
              //Copyright
              Padding(
                padding: REdgeInsets.symmetric(
                  horizontal: _screenXPadding,
                  vertical: _screenYPadding,
                ),
                child: Text(
                  '${LangKeys.appName} V-1.0',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 14.spMax,
                    color: AcnooAppColors.k03,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
