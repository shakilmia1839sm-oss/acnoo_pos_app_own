import 'package:get/get.dart';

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

class HomeController extends GetxController {
  RxInt currentIndex = 0.obs;

  Future<void> fetchApiData() async {
    UserInfoRepoSingleton.instance.getUserInfo();

    //----------Products Related Repos----------//
    BrandRepositorySingleton.instance.getBrandList();
    ProductCategoriesRepoSingleton.instance.getCategoryList();
    ProductColorRepoSingleton.getInstance().getColorList();
    ProductRepoSingleton.instance.getProductList();
    ProductSizeRepoSingleton.getInstance().getSizeList();
    UnitRepositorySingleton.instance.getUnitList();
    WarehouseRepository.getInstance().getWarehouseList();

    //----------Parties Related Repos----------//
    PartiesRepoSingleton.instance.getPartiesList();

    //----------Payment Repos----------//
    PaymentTypesRepoSingleton.instance.getPaymentTypes();
  }

  void handleOntap(int value) => currentIndex.value = value;

  @override
  void onInit() async {
    await fetchApiData().then((value) => update());
    super.onInit();
  }
}
