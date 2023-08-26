import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../controllers/home_controller.dart';
import '../modules/home_screen/views/home_screen_view.dart';
import '../modules/online_store/views/online_store_view.dart';
import '../modules/reports/views/reports_view.dart';
import '../../dashboard/sales/sales_list/views/sales_list_view.dart';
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
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: (value) => controller.handleOntap(value),

          //TODO:Fix Item background color
          items: navItems.entries
              .map((data) => BottomNavigationBarItem(
                  icon: Icon(data.value), label: data.key))
              .toList(),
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
