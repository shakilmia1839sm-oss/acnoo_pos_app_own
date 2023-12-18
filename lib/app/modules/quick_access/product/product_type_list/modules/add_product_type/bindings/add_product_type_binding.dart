import 'package:get/get.dart';

import '../controllers/add_product_type_controller.dart';

class AddProductTypeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddProductTypeController>(
      () => AddProductTypeController(),
    );
  }
}
