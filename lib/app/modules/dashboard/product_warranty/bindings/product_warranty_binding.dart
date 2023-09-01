import 'package:get/get.dart';

import '../controllers/product_warranty_controller.dart';

class ProductWarrantyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductWarrantyController>(
      () => ProductWarrantyController(),
    );
  }
}
