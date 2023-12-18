import 'package:get/get.dart';

import '../controllers/add_product_capacity_controller.dart';

class AddProductCapacityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddProductCapacityController>(
      () => AddProductCapacityController(),
    );
  }
}
