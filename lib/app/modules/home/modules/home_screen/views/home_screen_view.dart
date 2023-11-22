import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:reorderable_grid/reorderable_grid.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../controllers/home_controller.dart';
import '../controllers/home_screen_controller.dart';
import '../widgets/dashboard_overview.dart';

class HomeScreenView extends StatelessWidget {
  const HomeScreenView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeScreenController>(
      init: HomeScreenController(),
      builder: (controller) => Scaffold(
        //AppBar
        appBar: AppBar(
          leading: Padding(
            padding: REdgeInsets.only(left: 16),
            child: Container(
              height: 40.h,
              width: 40.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AcnooAppColors.kPrimary, width: 2),
                image: controller.userInfoRepo.userInfo?.image != null &&
                        controller.userInfoRepo.userInfo!.image!
                            .split('storage/')
                            .join('')
                            .isNotEmpty
                    ? DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(
                          controller.apiConfig.imageBaseUrl +
                              controller.userInfoRepo.userInfo!.image!,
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
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AcnooTextStyle.kHeadingText.copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Free plan',
                style: AcnooTextStyle.kSubtitleText,
              )
            ],
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Badge(
                child: Icon(FeatherIcons.bell),
              ),
            ),
            RSizedBox(width: 12)
          ],
        ),
        body: AcnooScaffoldContainer(
          topBarBgColor: AcnooAppColors.kbg,
          topBar: Padding(
            padding: REdgeInsets.only(left: 20, right: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Dashboard Overview'),
                AcnooSwitch.medium(
                  inactiveTrackColor: AcnooAppColors.kWhite,
                  value: controller.showDashboardOverview.value,
                  onChanged: (value) {
                    controller.showDashboardOverview.value = value;
                    controller.update();
                  },
                ),
              ],
            ),
          ),
          child: controller.showDashboardOverview.value
              ? AcnooDashboardOverview(overviewData: controller.overviewData)
              : SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //--------Grid Menus--------//
                      ObxValue(
                        (menuItems) => ReorderableGridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: 114 / 97,
                            mainAxisSpacing: 12.h,
                            crossAxisSpacing: 12.w,
                            crossAxisCount: 3,
                          ),
                          physics: NeverScrollableScrollPhysics(),
                          padding: REdgeInsets.fromLTRB(20, 16, 20, 12),
                          shrinkWrap: true,
                          itemCount: menuItems.length,
                          onReorder: (oldIndex, newIndex) =>
                              controller.onReorder(oldIndex, newIndex),
                          itemBuilder: (context, index) {
                            final _menuItem = menuItems[index];

                            return InkResponse(
                              key: ValueKey(_menuItem),
                              onTap: () => switch (_menuItem['title']) {
                                'Sales List' => Get.find<HomeController>()
                                    .currentIndex
                                    .value = 1,
                                'Reports' => Get.find<HomeController>()
                                    .currentIndex
                                    .value = 2,
                                _ => Get.toNamed(
                                    _menuItem["navigation"],

                                    //Add Other Arguments if necessary
                                    arguments: switch (
                                        controller.menuItems[index]["title"]) {
                                      "Sales" => {"isEditMode": false},
                                      "Purchase" => {"isEditMode": false},
                                      _ => null,
                                    },
                                  )
                              },
                              child: Container(
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: Color(_menuItem["color"]),
                                    borderRadius: BorderRadius.circular(6)),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      height: 46.h,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          fit: BoxFit.fitHeight,
                                          image: AssetImage(
                                            _menuItem["image"],
                                          ),
                                        ),
                                      ),
                                    ),
                                    RSizedBox(height: 4),
                                    Text(
                                      _menuItem["title"],
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 14.sp,
                                        color: AcnooAppColors.k02,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                        controller.menuItems,
                      ),

                      //What's New
                      Padding(
                        padding: REdgeInsets.fromLTRB(20, 12, 0, 12),
                        child: Text(
                          'What’s new',
                          style: AcnooTextStyle.kHeadingText.copyWith(
                              fontSize: 18.sp, color: AcnooAppColors.k02),
                        ),
                      ),
                      //What's New Banner
                      RSizedBox(
                        height: 150,
                        child: ListView.builder(
                          physics: BouncingScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          shrinkWrap: true,
                          itemCount: controller.bannerAds.length,
                          itemBuilder: (context, index) => Padding(
                            padding: REdgeInsets.only(
                                left: index == controller.bannerAds.length - 1
                                    ? 0
                                    : 20,
                                right: index == controller.bannerAds.length - 1
                                    ? 0
                                    : 18),
                            child: Container(
                              height: 150.h,
                              width: 318.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                image: DecorationImage(
                                  image:
                                      AssetImage(controller.bannerAds[index]),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      RSizedBox(height: 24),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
