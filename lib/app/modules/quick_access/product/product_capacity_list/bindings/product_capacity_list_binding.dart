import 'package:get/get.dart';

import '../controllers/product_capacity_list_controller.dart';

class ProductCapacityListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductCapacityListController>(
      () => ProductCapacityListController(),
    );
  }
}
