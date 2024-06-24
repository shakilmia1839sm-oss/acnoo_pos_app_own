import 'dart:convert';

import 'package:get/get.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../../services/storage_service/local_storage_service.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../data/app_info/app_info_repo.dart';

class HomeScreenController extends GetxController {
  final apiConfig = AcnooAppApi();
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final _appInfoRepo = AppInfoRepository.getInstance();

  final _box = Get.find<AcnooLocalStorageService>();
  final _storageKeys = AcnooLocalStorageKeys();

  //Dashboard Menu Items
  void onReorder(int oldIndex, int newIndex) {
    final item = menuItems.removeAt(oldIndex);
    menuItems.insert(newIndex, item);

    handleSavingGridOrder(menuItems);
  }

  RxList<Map<String, dynamic>> menuItems = <Map<String, dynamic>>[].obs;

  //Banner Ads
  List<String> bannerAds = [];
  Future<void> getBannerAds() async {
    bannerAds.clear();

    final _data = await _appInfoRepo.getBanners();
    if (_data != null) {
      _data.banners?.forEach((banner) {
        if (banner.value?.thumbnail != null) {
          bannerAds.add(banner.value!.thumbnail!);
          print("banner ads:${bannerAds.length}");
        }
      });
    }
    update();
  }

  @override
  void onInit() async {
    getUserInfo();
    getBannerAds();
    await handleRetriveGridOrder().then((_) => update());

    //For Subscription Popup
    // WidgetsBinding.instance
    //     .addPostFrameCallback((timeStamp) => Get.dialog(AcnooSubsPopup()));
    super.onInit();
  }

  void handleSavingGridOrder(List<Map<String, dynamic>> newOrder) {
    final _encodedData = jsonEncode(newOrder);
    _box.writeData(_storageKeys.quickGridOrder, _encodedData);
  }

  Future<void> handleRetriveGridOrder() async {
    menuItems.clear();
    final _data = _box.readData<String?>(_storageKeys.quickGridOrder);
    if (_data != null || _data is String) {
      final _decodedData = jsonDecode(_data) as List;
      final _newList =
          _decodedData.map((_) => _ as Map<String, dynamic>).toList();
      menuItems(_newList);
      return;
    }

    menuItems.addAll(_defaultOrder);
    return;
  }

  List<Map<String, dynamic>> _defaultOrder = [
    {
      "title": "Sales",
      "color": 0xffEDFAFF,
      "navigation": "/add-sales",
      "image": "assets/images/grid_menu/light_theme/grid_item01.png",
      "arguments": {"isEditMode": false},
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
      "image": "assets/images/grid_menu/light_theme/grid_item03.png",
      "arguments": {"isEditMode": false},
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

    /*{
      "title": "Loan List",
      "color": 0xffEDFAFF,
      "navigation": "/loan-list",
      "image": "assets/images/grid_menu/light_theme/grid_item18.png"
    },*/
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
      "title": "Reports",
      "color": 0xffFFF3FB,
      "navigation": "/reports",
      "image": "assets/images/grid_menu/light_theme/grid_item07.png"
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

    /*{
      "title": "Warranty",
      "color": 0xffEDFAFF,
      "navigation": "/product-warranty",
      "image": "assets/images/grid_menu/light_theme/grid_item12.png"
    },
    {
      "title": "SMS",
      "color": 0xffFFF6ED,
      "navigation": "/send-sms",
      "image": "assets/images/grid_menu/light_theme/grid_item13.png"
    },
    {
      "title": "HRM",
      "color": 0xffEAFFEA,
      "navigation": null,
      "image": "assets/images/grid_menu/light_theme/grid_item17.png"
    },
    {
      "title": "TopUp",
      "color": 0xffFFF6ED,
      "navigation": "/topup",
      "image": "assets/images/grid_menu/light_theme/grid_item16.png"
    },*/

    {
      "title": "Warehouse",
      "color": 0xffEDFAFF,
      "navigation": "/warehouse-list",
      "image": "assets/images/grid_menu/light_theme/grid_item19.png"
    },
    {
      "title": "Return List",
      "color": 0xffEDEFFF,
      "navigation": "/return-list",
      "image": "assets/images/grid_menu/light_theme/grid_item20.png"
    },
  ];

  void getUserInfo() async => await userInfoRepo.updateUserInfo().then(
        (_) => update(),
      );
}
