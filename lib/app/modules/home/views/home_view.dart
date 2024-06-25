import 'package:electronics_pos/app/modules/user_settings/dashboard/controllers/dashboard_controller.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import '../../../widgets/constants.dart';
import '../../user_settings/dashboard/views/dashboard_view.dart';
import '../controllers/home_controller.dart';
import '../modules/home_screen/views/home_screen_view.dart';
import '../modules/online_store/views/online_store_view.dart';
import '../modules/reports/views/reports_view.dart';
import '../modules/user_settings/views/user_settings_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    final _activeColor = AcnooAppColors.kPrimary;
    final _inactiveColor = AcnooAppColors.kParagraphColor;
    List<BottomNavigationBarItem> navItems = [
      BottomNavigationBarItem(
        icon: Icon(
          IconlyLight.home,
          color: _inactiveColor,
        ),
        activeIcon: Icon(
          IconlyBold.home,
          color: _activeColor,
        ),
        label: LangKeys.home.tr,
      ),
      BottomNavigationBarItem(
        icon: Icon(
          IconlyLight.category,
          color: _inactiveColor,
        ),
        activeIcon: Icon(
          IconlyBold.category,
          color: _activeColor,
        ),
        label: LangKeys.dashBoard.tr,
      ),
      BottomNavigationBarItem(
        icon: Icon(
          IconlyLight.document,
          color: _inactiveColor,
        ),
        activeIcon: Icon(
          IconlyBold.document,
          color: _activeColor,
        ),
        label: LangKeys.reports.tr,
      ),

      // TODO:Enable this for next version
      // /*
      BottomNavigationBarItem(
        icon: Icon(
          MdiIcons.storefrontOutline,
          color: _inactiveColor,
        ),
        activeIcon: Icon(
          MdiIcons.storefront,
          color: _activeColor,
        ),
        label: 'Online Store',
      ),
      // */
      BottomNavigationBarItem(
        icon: Icon(
          IconlyLight.profile,
          color: _inactiveColor,
        ),
        activeIcon: Icon(
          IconlyBold.profile,
          color: _activeColor,
        ),
        label: LangKeys.profile.tr,
      ),
    ];
    return GetX<HomeController>(
      init: HomeController(),
      builder: (controller) => WillPopScope(
        onWillPop: () async {
          var _result = await showDialog<bool>(
            context: context,
            builder: (popupContext) => ShowRemoveAlert(
              msg: LangKeys.areYouSureToExitAPos.tr,
              onCancel: () => Navigator.pop(popupContext, false),
              onYes: () => Navigator.pop(popupContext, true),
            ),
          );
          if (_result == null) return false;
          return _result;
        },
        child: Scaffold(
          bottomNavigationBar: Container(
            height: MediaQuery.of(context).size.height * 0.095,
            decoration: BoxDecoration(
              color: AcnooAppColors.kWhite,
            ),
            child: Row(
              children: List.generate(navItems.length, (index) {
                final item = navItems[index];
                return Expanded(
                  child: Material(
                    child: InkWell(
                      onTap: () {
                        controller.currentIndex(index);
                        if (index == 1) {
                          Get.isRegistered<DashboardController>()
                              ? Get.find<DashboardController>().overviewData()
                              : Get.put(DashboardController());
                        }
                      },
                      child: Tooltip(
                        message: item.label,
                        child: AspectRatio(
                          aspectRatio: 83 / 72,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: index == controller.currentIndex.value
                                  ? AcnooAppColors.kWhite
                                  : AcnooAppColors.kWhite,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: index == controller.currentIndex.value
                                      ? item.activeIcon
                                      : item.icon,
                                ),
                                Gap(4),
                                Flexible(
                                  child: Text(
                                    item.label ?? '',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .bottomNavigationBarTheme
                                        .unselectedLabelStyle
                                        ?.copyWith(
                                          color: index ==
                                                  controller.currentIndex.value
                                              ? AcnooAppColors.kPrimary
                                              : AcnooAppColors.kParagraphColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          body: IndexedStack(
            index: controller.currentIndex.value,
            children: [
              HomeScreenView(),
              DashboardView(),
              ReportsView(),
              OnlineStoreView(),
              UserSettingsView(),
            ],
          ),
        ),
      ),
    );
  }
}
