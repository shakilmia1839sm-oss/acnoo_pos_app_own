import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/user_settings_controller.dart';

class UserSettingsView extends StatelessWidget {
  const UserSettingsView({super.key});
  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> settingsItems = [
      // TODO:Enable disabled features for next version
      {
        'title': 'My Profile',
        'icon': FeatherIcons.user,
        'color': 0xff567DF4,
        'navigation': '/my-profile',
        'arguments': null,
      },
      {
        'title': 'Your Package',
        'icon': UniconsLine.gift,
        'color': 0xffFF722C,
        'navigation': '/your-package',
        'arguments': null,
      },
      {
        'title': 'Dashboard',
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
        'title': 'Settings',
        'icon': FeatherIcons.tool,
        'color': 0xff04D0F8,
        'navigation': '/settings',
        'arguments': null,
      },
      {
        'title': 'Invoice Print',
        'icon': FeatherIcons.fileText,
        'color': 0xff567DF4,
        'navigation': '/invoice-print-setting',
        'arguments': {'fromTransaction': false},
      },
      {
        'title': 'Invoice Prefix',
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
        'title': 'Support & Helpdesk',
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
        'title': 'Terms & Conditions',
        'icon': FeatherIcons.helpCircle,
        'color': 0xffB218C9,
        'navigation': '/terms-conditions',
        'arguments': null,
      },
      {
        'title': 'About Us',
        'icon': FeatherIcons.alertCircle,
        'color': 0xff04D0F8,
        'navigation': '/about-us',
        'arguments': null,
      },
      {
        'title': 'Log Out',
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
            padding: REdgeInsets.only(left: 16),
            child: Container(
              height: 40.h,
              width: 40.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AcnooAppColors.kPrimary, width: 2),
                image: controller.userInfoRepo.userInfo?.business?.image != null
                    ? DecorationImage(
                        fit: BoxFit.fitWidth,
                        image: NetworkImage(
                          controller.apiConfig.imageBaseUrl +
                              (controller
                                      .userInfoRepo.userInfo?.business?.image ??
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
          titleSpacing: 16.w,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                controller.userInfoRepo.userInfo?.business?.name ?? 'Shop Name',
                style: AcnooTextStyle.kHeadingText
                    .copyWith(fontSize: 20.sp, fontWeight: FontWeight.w500),
              ),
              Text(
                'Free plan',
                style: AcnooTextStyle.kSubtitleText,
              )
            ],
          ),
        ),
        body: AcnooScaffoldContainer(
          child: ListView(
            padding: REdgeInsets.symmetric(vertical: 16),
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
                padding: REdgeInsets.all(20),
                child: Text(
                  'Acnoo POS V-1.0',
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
