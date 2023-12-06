import 'package:get/get.dart';

import '../controllers/add_product_brand_model_controller.dart';

class AddProductBrandModelBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddProductBrandModelController>(
      () => AddProductBrandModelController(),
    );
  }
}
