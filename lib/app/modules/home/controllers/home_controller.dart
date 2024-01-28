import 'package:get/get.dart';

import '../../../../services/storage_service/local_storage_service.dart';
import '../../../data/business/business_settings/business_settings_repo.dart';
import '../../../data/business/parties/parties_repo.dart';
import '../../../data/business/sales/payment_type/payment_type_repo.dart';
import '../../../data/products/brands/brands_repo.dart';
import '../../../data/products/category/categories_repo.dart';
import '../../../data/products/colors/colors_repo.dart';
import '../../../data/products/products/products_repo.dart';
import '../../../data/products/sizes/sizes_repo.dart';
import '../../../data/products/units/units_repo.dart';
import '../../../data/products/warehouse/warehouse_repo.dart';
import '../../../data/user_info/user_info_repo.dart';
import '../../../widgets/common_widgets.dart';

class HomeController extends GetxController {
  RxInt currentIndex = 0.obs;
  final _businessSettings = Get.find<BusinessSettingsRepository>();
  final _box = Get.find<AcnooLocalStorageService>();
  final _storageKeys = AcnooLocalStorageKeys();

  Future<void> fetchApiData() async {
    UserInfoRepoSingleton.instance.getUserInfo();
    await _businessSettings.getBusinessSettings(reloadSettings: true);

    //----------Products Related Repos----------//
    BrandRepositorySingleton.instance.getBrandList();
    ProductCategoriesRepoSingleton.instance.getCategoryList();
    ProductColorRepoSingleton.instance.getColorList();
    ProductRepoSingleton.instance.getProductList();
    ProductSizesRepoSingleton.instance.getSizeList();
    UnitRepositorySingleton.instance.getUnitList();
    WarehouseRepoSingleton.instance.getWarehouseList();

    //----------Parties Related Repos----------//
    PartiesRepoSingleton.instance.getPartiesList();

    //----------Payment Repos----------//
    PaymentTypesRepoSingleton.instance.getPaymentTypes();
  }

  void handleOntap(int value) => currentIndex.value = value;

  DateTime? currentBackPressTime;
  Future<bool> onWillPop() {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      showScaffoldToast(
        context: Get.context!,
        message: 'Are you sure you want to exit? Press back again to exit.',
      );
      return Future.value(false);
    }
    return Future.value(true);
  }

  @override
  void onInit() async {
    _businessSettings.token = _box.readData(_storageKeys.bearerToken);
    await fetchApiData().then((value) => update());
    super.onInit();
  }
}
