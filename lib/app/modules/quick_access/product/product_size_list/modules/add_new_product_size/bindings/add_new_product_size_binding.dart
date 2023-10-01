import 'package:get/get.dart';

import '../controllers/add_new_product_size_controller.dart';

class AddNewProductSizeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddNewProductSizeController>(
      () => AddNewProductSizeController(),
    );
  }
}
