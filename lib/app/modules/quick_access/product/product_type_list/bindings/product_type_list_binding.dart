import 'package:get/get.dart';

import '../controllers/product_type_list_controller.dart';

class ProductTypeListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductTypeListController>(
      () => ProductTypeListController(),
    );
  }
}
