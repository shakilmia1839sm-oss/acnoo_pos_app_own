import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/user_info/user_info_repo.dart';

class HomeScreenController extends GetxController {
  final apiConfig = AcnooAppApi();
  final userInfoRepo = UserInfoRepoSingleton.instance;

  final GetStorage box = GetStorage();

  //Dashboard Menu Items
  void onReorder(int oldIndex, int newIndex) {
    final item = menuItems.removeAt(oldIndex);
    menuItems.insert(newIndex, item);
  }

  RxList<Map<String, dynamic>> menuItems = <Map<String, dynamic>>[].obs;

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
    getUserInfo();
    await box.writeIfNull('quickAccess', jsonEncode(defaultOrder));
    var _data = await box.read('quickAccess');

    if (_data != null) {
      var _decodedData = jsonDecode(_data);
      print(_decodedData.runtimeType);
      if (_decodedData is List<Map<String, dynamic>>) {
        menuItems(_decodedData);

        print("object");
      }
    } else {}

    menuItems(defaultOrder);

    //For Subscription Popup
    // WidgetsBinding.instance
    //     .addPostFrameCallback((timeStamp) => Get.dialog(AcnooSubsPopup()));
  }

  //TODO:Fix Saving OrderList

  List<Map<String, dynamic>> defaultOrder = [
    {
      "title": "Sales",
      "color": 0xffEDFAFF,
      "navigation": "/add-sales",
      "image": "assets/images/grid_menu/light_theme/grid_item01.png"
    },
    {
      "title": "Parties",
      "color": 0xffFFF6ED,
      "navigation": "/parties-list",
      "image": "assets/images/grid_menu/light_theme/grid_item02.png"
    },
    {
      "title": "Purchase",
      "color": 0xffEAFFEA,
      "navigation": "/add-purchase",
      "image": "assets/images/grid_menu/light_theme/grid_item03.png"
    },
    {
      "title": "Products",
      "color": 0xffEAFFEA,
      "navigation": "/product-list",
      "image": "assets/images/grid_menu/light_theme/grid_item04.png"
    },
    {
      "title": "Due List",
      "color": 0xffEDFAFF,
      "navigation": "/due-list",
      "image": "assets/images/grid_menu/light_theme/grid_item05.png"
    },
    {
      "title": "Stock",
      "color": 0xffFFF4F4,
      "navigation": "/stock-list",
      "image": "assets/images/grid_menu/light_theme/grid_item06.png"
    },
    {
      "title": "Reports",
      "color": 0xffFFF3FB,
      "navigation": "/reports",
      "image": "assets/images/grid_menu/light_theme/grid_item07.png"
    },
    {
      "title": "Sales List",
      "color": 0xffFFF4F4,
      "navigation": "/sales-list",
      "image": "assets/images/grid_menu/light_theme/grid_item08.png"
    },
    {
      "title": "Purchase List",
      "color": 0xffEDEFFF,
      "navigation": "/purchase-list",
      "image": "assets/images/grid_menu/light_theme/grid_item09.png"
    },
    {
      "title": "Loss/Profit",
      "color": 0xffEDFAFF,
      "navigation": "/loss-profit",
      "image": "assets/images/grid_menu/light_theme/grid_item10.png"
    },
    {
      "title": "Ledger",
      "color": 0xffEAFFEA,
      "navigation": "/ledger-list",
      "image": "assets/images/grid_menu/light_theme/grid_item11.png"
    },
    {
      "title": "TopUp",
      "color": 0xffFFF6ED,
      "navigation": "/topup",
      "image": "assets/images/grid_menu/light_theme/grid_item16.png"
    },
    {
      "title": "SMS",
      "color": 0xffFFF6ED,
      "navigation": "/send-sms",
      "image": "assets/images/grid_menu/light_theme/grid_item13.png"
    },
    {
      "title": "Income",
      "color": 0xffFFF3FB,
      "navigation": "/income-list",
      "image": "assets/images/grid_menu/light_theme/grid_item14.png"
    },
    {
      "title": "Expense",
      "color": 0xffEDFAFF,
      "navigation": "/expense-list",
      "image": "assets/images/grid_menu/light_theme/grid_item15.png"
    },
    {
      "title": "Warranty",
      "color": 0xffEDFAFF,
      "navigation": "/product-warranty",
      "image": "assets/images/grid_menu/light_theme/grid_item12.png"
    },
  ];

  void getUserInfo() async {
    await userInfoRepo.updateUserInfo();
    update();
  }
}
