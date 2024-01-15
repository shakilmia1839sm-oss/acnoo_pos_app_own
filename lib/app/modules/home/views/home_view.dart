import 'package:electronics_pos/app/modules/user_settings/dashboard/views/dashboard_view.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../widgets/constants.dart';
import '../controllers/home_controller.dart';
import '../modules/home_screen/views/home_screen_view.dart';
import '../modules/online_store/views/online_store_view.dart';
import '../modules/reports/views/reports_view.dart';
import '../modules/user_settings/views/user_settings_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Map<String, IconData> navItems = <String, IconData>{
      "Home": FeatherIcons.home,
      // "Sales List": FeatherIcons.shoppingCart,
      "Dashboard": IconlyLight.category,
      "Reports": IconlyLight.document,
      "Online Store": MdiIcons.storefrontOutline,
      "Profile": IconlyLight.profile,
    };
    return GetX<HomeController>(
      init: HomeController(),
      builder: (controller) => Scaffold(
        bottomNavigationBar: Container(
          height: 72,
          decoration: BoxDecoration(
            color: AcnooAppColors.kWhite,
          ),
          child: Row(
            children: List.generate(navItems.length, (index) {
              final item = navItems.entries.toList()[index];
              return Expanded(
                child: Material(
                  child: InkWell(
                    onTap: () => controller.currentIndex(index),
                    child: Tooltip(
                      message: item.key,
                      child: AspectRatio(
                        aspectRatio: 83 / 72,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: index == controller.currentIndex.value
                                ? AcnooAppColors.kbg
                                : null,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Icon(
                                  item.value,
                                  color: index == controller.currentIndex.value
                                      ? AcnooAppColors.kPrimary
                                      : AcnooAppColors.kParagraphColor,
                                ),
                              ),
                              Gap(4),
                              Flexible(
                                child: Text(
                                  item.key,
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
    );
  }
}
