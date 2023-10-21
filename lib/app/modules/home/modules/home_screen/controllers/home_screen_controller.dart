import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/common_widgets.dart';

class HomeScreenController extends GetxController {
  final apiConfig = AcnooAppApi();
  final userInfoRepo = UserInfoRepoSingleton.instance;

  //Dashboard Menu Items
  List<Map<String, dynamic>> menuItems = [
    {
      "title": "Sales",
      "color": Color(0xffEDFAFF),
      "navigation": "/add-sales",
      "image": "assets/images/grid_menu/light_theme/grid_item01.png"
    },
    {
      "title": "Parties",
      "color": Color(0xffFFF6ED),
      "navigation": "/parties-list",
      "image": "assets/images/grid_menu/light_theme/grid_item02.png"
    },
    {
      "title": "Purchase",
      "color": Color(0xffEAFFEA),
      "navigation": "/add-purchase",
      "image": "assets/images/grid_menu/light_theme/grid_item03.png"
    },
    {
      "title": "Products",
      "color": Color(0xffEAFFEA),
      "navigation": "/product-list",
      "image": "assets/images/grid_menu/light_theme/grid_item04.png"
    },
    {
      "title": "Due List",
      "color": Color(0xffEDFAFF),
      "navigation": "/due-list",
      "image": "assets/images/grid_menu/light_theme/grid_item05.png"
    },
    {
      "title": "Stock",
      "color": Color(0xffFFF4F4),
      "navigation": "/stock-list",
      "image": "assets/images/grid_menu/light_theme/grid_item06.png"
    },
    {
      "title": "Reports",
      "color": Color(0xffFFF3FB),
      "navigation": "/reports",
      "image": "assets/images/grid_menu/light_theme/grid_item07.png"
    },
    {
      "title": "Sales List",
      "color": Color(0xffFFF4F4),
      "navigation": "/sales-list",
      "image": "assets/images/grid_menu/light_theme/grid_item08.png"
    },
    {
      "title": "Purchase List",
      "color": Color(0xffEDEFFF),
      "navigation": "/purchase-list",
      "image": "assets/images/grid_menu/light_theme/grid_item09.png"
    },
    {
      "title": "Loss/Profit",
      "color": Color(0xffEDFAFF),
      "navigation": "/loss-profit",
      "image": "assets/images/grid_menu/light_theme/grid_item10.png"
    },
    {
      "title": "Ledger",
      "color": Color(0xffEAFFEA),
      "navigation": "/ledger-list",
      "image": "assets/images/grid_menu/light_theme/grid_item11.png"
    },
    {
      "title": "TopUp",
      "color": Color(0xffFFF6ED),
      "navigation": "/topup",
      "image": "assets/images/grid_menu/light_theme/grid_item16.png"
    },
    {
      "title": "SMS",
      "color": Color(0xffFFF6ED),
      "navigation": "/send-sms",
      "image": "assets/images/grid_menu/light_theme/grid_item13.png"
    },
    {
      "title": "Income",
      "color": Color(0xffFFF3FB),
      "navigation": "/income-list",
      "image": "assets/images/grid_menu/light_theme/grid_item14.png"
    },
    {
      "title": "Expense",
      "color": Color(0xffEDFAFF),
      "navigation": "/expense-list",
      "image": "assets/images/grid_menu/light_theme/grid_item15.png"
    },
    {
      "title": "Warranty",
      "color": Color(0xffEDFAFF),
      "navigation": "/product-warranty",
      "image": "assets/images/grid_menu/light_theme/grid_item12.png"
    },
  ];

  //Banner Ads
  List<String> bannerAds = [
    'assets/images/banner_images/banner_image01.png',
    'assets/images/banner_images/banner_image02.png'
  ];

  RxBool showDashboardOverview = false.obs;

  Map<String, dynamic> overviewData = {
    "Total Item": 50,
    "Item Category": 20,
    "Stock Value": 55000,
    "Low Stock": 10,
    "Total Sales": 250000,
    "Paid Sale": 120000,
    "Due Sale": 250000 - 120000,
    "Total Purchase": 250000,
    "Paid Purchase": 120000,
    "Due Purchase": 250000 - 120120,
    "Total Profit": 24810,
    "Total Loss": 20850,
    "Total Expense": 85750,
    "Total Income": 135000,
  };

  @override
  void onInit() async {
    super.onInit();
    //For Subscription Popup
    WidgetsBinding.instance
        .addPostFrameCallback((timeStamp) => Get.dialog(AcnooSubsPopup()));
    await userInfoRepo.getUserInfo().then((value) => update());
  }
}
