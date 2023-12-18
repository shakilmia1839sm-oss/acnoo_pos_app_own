import 'package:get/get.dart';

import '../controllers/add_product_weight_controller.dart';

class AddProductWeightBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddProductWeightController>(
      () => AddProductWeightController(),
    );
  }
}
