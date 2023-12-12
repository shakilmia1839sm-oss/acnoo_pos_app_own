import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../controllers/home_controller.dart';
import '../modules/home_screen/views/home_screen_view.dart';
import '../modules/online_store/views/online_store_view.dart';
import '../modules/reports/views/reports_view.dart';
import '../../quick_access/sales/sales_list/views/sales_list_view.dart';
import '../modules/user_settings/views/user_settings_view.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Map<String, IconData> navItems = <String, IconData>{
      "Home": FeatherIcons.home,
      "Sales List": FeatherIcons.shoppingCart,
      "Reports": IconlyLight.document,
      "Online Store": MdiIcons.storefrontOutline,
      "Profile": IconlyLight.profile,
    };
    return Obx(
      () => Scaffold(
        bottomNavigationBar: BottomAppBar(
          elevation: 1,
          child: Row(
              children: List.generate(
            navItems.length,
            (index) => Expanded(
              child: InkWell(
                onTap: () => controller.handleOntap(index),
                child: Container(
                  // width: 90.w,
                  padding: EdgeInsets.symmetric(vertical: 10),
                  color: index == controller.currentIndex.value
                      ? Color(0xffEEF3FF)
                      : null,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        navItems.values.toList()[index],
                        color: index == controller.currentIndex.value
                            ? AcnooAppColors.kPrimary
                            : AcnooAppColors.kParagraphColor,
                      ),
                      // RSizedBox.vertical(4),
                      Gap(4),
                      Text(
                        navItems.keys.toList()[index],
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: index == controller.currentIndex.value
                              ? AcnooAppColors.kPrimary
                              : AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )),
        ),
        body: IndexedStack(
          index: controller.currentIndex.value,
          children: [
            HomeScreenView(),
            SalesListView(),
            ReportsView(),
            OnlineStoreView(),
            UserSettingsView(),
          ],
        ),
      ),
    );
  }
}
