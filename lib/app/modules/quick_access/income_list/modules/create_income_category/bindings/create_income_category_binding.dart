import 'package:get/get.dart';

import '../controllers/create_income_category_controller.dart';

class CreateIncomeCategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateIncomeCategoryController>(
      () => CreateIncomeCategoryController(),
    );
  }
}
