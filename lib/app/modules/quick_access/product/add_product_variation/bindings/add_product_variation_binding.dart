import 'package:get/get.dart';

import '../controllers/add_product_variation_controller.dart';

class AddProductVariationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddProductVariationController>(
      () => AddProductVariationController(),
    );
  }
}
