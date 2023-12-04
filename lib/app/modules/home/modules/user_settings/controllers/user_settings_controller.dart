import 'package:electronics_pos/app/data/business/due_list/due_list_repo.dart';
import 'package:electronics_pos/app/data/business/parties/parties_repo.dart';
import 'package:electronics_pos/app/data/business/sales/installment_days/days_repo.dart';
import 'package:electronics_pos/app/data/business/sales/installment_type/installment_type_repo.dart';
import 'package:electronics_pos/app/data/business/sales/payment_type/payment_type_repo.dart';
import 'package:electronics_pos/app/data/business/sales/sale/sales_repo.dart';
import 'package:electronics_pos/app/data/products/brands/brands_repo.dart';
import 'package:electronics_pos/app/data/products/category/categories_repo.dart';
import 'package:electronics_pos/app/data/products/colors/colors_repo.dart';
import 'package:electronics_pos/app/data/products/products/products_repo.dart';
import 'package:electronics_pos/app/data/products/purchase/purchase_repo.dart';
import 'package:electronics_pos/app/data/products/sizes/sizes_repo.dart';
import 'package:electronics_pos/app/data/products/units/units_repo.dart';
import 'package:electronics_pos/app/data/products/warehouse/warehouse_repo.dart';
import 'package:electronics_pos/app/data/user_info/bank_accounts/banks_repo.dart';
import 'package:electronics_pos/app/data/user_info/user_info_repo.dart';
import 'package:electronics_pos/services/storage_service/local_storage_service.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../../services/api_services/api_const.dart';

class UserSettingsController extends GetxController {
  final GetStorage box = GetStorage();
  final storageKeys = AcnooLocalStorageKeys();

  RxBool isDarkMode = Get.isDarkMode.obs;

  final apiConfig = AcnooAppApi();
  final userInfoRepo = UserInfoRepoSingleton.instance;

  void eraseRepo() {
    //----------User Related Repos----------//
    UserInfoRepoSingleton.clearInstance();
    BanksRepoSingleton.clearInstance();

    //----------Products Related Repos----------//
    BrandRepositorySingleton.clearInstance();
    ProductCategoriesRepoSingleton.clearInstance();
    ProductColorRepoSingleton.clearInstance();
    ProductRepoSingleton.clearInstance();
    ProductSizesRepoSingleton.clearInstance();
    UnitRepositorySingleton.clearInstance();
    WarehouseRepoSingleton.clearInstance();
    PurchaseRepoSingleton.clearInstance();

    //----------Parties Related Repos----------//
    PartiesRepoSingleton.clearInstance();
    SalesRepoSingleton.clearInstance();
    DueListRepoSingleton.clearInstance();
    InstallmentDaysRepoSingleton.clearInstance();
    InstallmentTypeRepoSingleton.clearInstance();
    PaymentTypesRepoSingleton.clearInstance();
  }

  Future<void> eraseSavedValues() async {
    await box.remove(storageKeys.bearerToken);
    await box.remove(storageKeys.profileUpdated);
    eraseRepo();
  }

  void handleLogout() async => await eraseSavedValues().then(
        (value) {
          Get.offAllNamed('/welcome');
        },
      );
}
