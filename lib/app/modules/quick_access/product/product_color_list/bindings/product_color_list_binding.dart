import 'package:get/get.dart';

import '../controllers/product_color_list_controller.dart';

class ProductColorListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductColorListController>(
      () => ProductColorListController(),
    );
  }
}
