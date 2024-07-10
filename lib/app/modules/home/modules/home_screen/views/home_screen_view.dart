import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:reorderable_grid/reorderable_grid.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../controllers/home_controller.dart';
import '../controllers/home_screen_controller.dart';

class HomeScreenView extends StatelessWidget {
  const HomeScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<HomeScreenController>(
      init: HomeScreenController(),
      builder: (controller) => Scaffold(
        //AppBar
        appBar: AppBar(
          leading: Padding(
            padding: REdgeInsets.only(left: _screenXPadding),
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
                controller.userInfoRepo.userInfo?.business?.plan?.name ?? 'N/A',
                style: AcnooTextStyle.kSubtitleText,
              )
            ],
          ),
          /*  actions: [
            IconButton(
              onPressed: () {},
              icon: Badge(
                child: Icon(FeatherIcons.bell),
              ),
            ),
            RSizedBox(width: 12)
          ], */
        ),
        body: AcnooScaffoldContainer(
          /* topBarBgColor: AcnooAppColors.kbg,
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
          ), */
          child:
              /* controller.showDashboardOverview.value
              ? AcnooDashboardOverview()
              :*/
              SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //--------Grid Menus--------//
                ObxValue(
                  (menuItems) => ReorderableGridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      childAspectRatio: 114 / 97,
                      mainAxisSpacing: 12.h,
                      crossAxisSpacing: 12.w,
                      crossAxisCount: 3,
                    ),
                    physics: NeverScrollableScrollPhysics(),
                    padding: REdgeInsets.fromLTRB(
                      _screenXPadding,
                      _screenYPadding,
                      _screenXPadding,
                      _screenYPadding,
                    ),
                    shrinkWrap: true,
                    itemCount: menuItems.length,
                    onReorder: (oldIndex, newIndex) =>
                        controller.onReorder(oldIndex, newIndex),
                    itemBuilder: (context, index) {
                      final _menuItem = menuItems[index];

                      return InkResponse(
                        key: ValueKey(_menuItem),
                        onTap: () {
                          final _homeController = Get.find<HomeController>();

                          return switch (_menuItem['title']) {
                            /*'Sales List' =>
                            Get.find<HomeController>().currentIndex.value = 1,*/
                            'Reports' => _homeController.currentIndex.value = 2,
                            _ => _menuItem["navigation"] != null
                                ? Get.toNamed(
                                    _menuItem["navigation"],
                                    arguments: _menuItem["arguments"],
                                  )
                                : showScaffoldToast(
                                    context: context,
                                    message: LangKeys.comingSoon.tr,
                                  ),
                          };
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
                                (_menuItem["title"] as String).tr,
                                style: AcnooTextStyle.kSubtitleText.copyWith(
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
                  padding: REdgeInsets.fromLTRB(_screenXPadding, 6, 0, 6),
                  child: Text(
                    LangKeys.videoTutorialAndFaqs.tr,
                    style: AcnooTextStyle.kHeadingText.copyWith(
                      fontSize: 18.sp,
                      color: AcnooAppColors.k02,
                    ),
                  ),
                ),
                //What's New Banner
                RSizedBox(
                  height: 150,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    addAutomaticKeepAlives: false,
                    itemCount: controller.bannerAds.length,
                    itemBuilder: (context, index) {
                      final _url = controller.apiConfig.imageBaseUrl +
                          controller.bannerAds[index];
                      return InkWell(
                        onTap: () => Get.toNamed('/support-helpdesk'),
                        child: AspectRatio(
                          aspectRatio: (318.w / 150.h),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: Image.network(
                              _url,
                              fit: BoxFit.fitWidth,
                            ),
                          ),
                        ).marginOnly(
                          left: index == 0 ? _screenXPadding.w : 0,
                          right: _screenXPadding.w,
                        ),
                      );
                    },
                  ),
                ),
                const RSizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
