import 'package:get/get.dart';

import '../controllers/product_brand_model_list_controller.dart';

class ProductBrandModelListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductBrandModelListController>(
      () => ProductBrandModelListController(),
    );
  }
}
