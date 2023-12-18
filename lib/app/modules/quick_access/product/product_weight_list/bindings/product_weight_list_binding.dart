import 'package:get/get.dart';

import '../controllers/product_weight_list_controller.dart';

class ProductWeightListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductWeightListController>(
      () => ProductWeightListController(),
    );
  }
}
