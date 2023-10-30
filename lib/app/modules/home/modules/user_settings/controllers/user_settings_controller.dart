import 'package:electronics_pos/app/data/business/parties/parties_repo.dart';
import 'package:electronics_pos/app/data/business/sales/sale/sales_repo.dart';
import 'package:electronics_pos/app/data/products/brands/brands_repo.dart';
import 'package:electronics_pos/app/data/products/category/categories_repo.dart';
import 'package:electronics_pos/app/data/products/colors/colors_repo.dart';
import 'package:electronics_pos/app/data/products/products/products_repo.dart';
import 'package:electronics_pos/app/data/products/purchase/purchase_repo.dart';
import 'package:electronics_pos/app/data/products/sizes/sizes_repo.dart';
import 'package:electronics_pos/app/data/products/units/units_repo.dart';
import 'package:electronics_pos/app/data/products/warehouse/warehouse_repo.dart';
import 'package:electronics_pos/app/data/user_info/user_info_repo.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../../services/api_services/api_const.dart';

class UserSettingsController extends GetxController {
  final GetStorage box = GetStorage();

  RxBool isDarkMode = Get.isDarkMode.obs;

  final apiConfig = AcnooAppApi();
  final userInfoRepo = UserInfoRepoSingleton.instance;

  void eraseRepo() {
    UserInfoRepoSingleton.clearInstance();

    //----------Products Related Repos----------//
    BrandRepositorySingleton.clearInstance();
    ProductCategoriesRepoSingleton.clearInstance();
    ProductColorRepoSingleton.clearInstance();
    ProductRepoSingleton.clearInstance();
    ProductSizesRepoSingleton.clearInstance();
    UnitRepositorySingleton.clearInstance();
    WarehouseRepoSingleton.clearInstance();

    //----------Parties Related Repos----------//
    PartiesRepoSingleton.clearInstance();
    SalesRepoSingleton.clearInstance();
    PurchaseRepoSingleton.clearInstance();
  }

  Future<void> eraseSavedValues() async {
    await box.remove('jwt');
    await box.remove('isProfileCompleted');
    eraseRepo();
  }

  void handleLogout() async => await eraseSavedValues().then(
        (value) {
          Get.offAllNamed('/welcome');
        },
      );
}
