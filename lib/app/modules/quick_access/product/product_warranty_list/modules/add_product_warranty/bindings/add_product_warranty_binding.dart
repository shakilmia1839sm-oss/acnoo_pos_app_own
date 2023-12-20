import 'package:get/get.dart';

import '../controllers/add_product_warranty_controller.dart';

class AddProductWarrantyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddProductWarrantyController>(
      () => AddProductWarrantyController(),
    );
  }
}
