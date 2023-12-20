import 'package:get/get.dart';

import '../controllers/product_warranty_list_controller.dart';

class ProductWarrantyListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductWarrantyListController>(
      () => ProductWarrantyListController(),
    );
  }
}
