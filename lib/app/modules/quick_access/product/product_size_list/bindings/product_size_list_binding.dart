import 'package:get/get.dart';

import '../controllers/product_size_list_controller.dart';

class ProductSizeListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductSizeListController>(
      () => ProductSizeListController(),
    );
  }
}
