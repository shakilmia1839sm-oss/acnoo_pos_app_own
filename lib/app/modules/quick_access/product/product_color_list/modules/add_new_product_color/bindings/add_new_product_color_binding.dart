import 'package:get/get.dart';

import '../controllers/add_new_product_color_controller.dart';

class AddNewProductColorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddNewProductColorController>(
      () => AddNewProductColorController(),
    );
  }
}
