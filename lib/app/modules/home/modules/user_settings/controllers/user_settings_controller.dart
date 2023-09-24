import 'package:electronics_pos/app/data/products/brands/brands_repo.dart';
import 'package:electronics_pos/app/data/products/category/categories_repo.dart';
import 'package:electronics_pos/app/data/products/units/units_repo.dart';
import 'package:electronics_pos/app/data/products/warehouse/warehouse_repo.dart';
import 'package:electronics_pos/app/data/user_info/user_info_repo.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class UserSettingsController extends GetxController {
  final GetStorage box = GetStorage();

  RxBool isDarkMode = Get.isDarkMode.obs;

  void eraseRepo() {
    UserInfoRepoSingleton.clearInstance();
    ProductCategoriesRepoSingleton.clearInstance();
    BrandRepositorySingleton.clearInstance();
    UnitRepositorySingleton.clearInstance();
    WarehouseRepoSingleton.clearInstance();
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
