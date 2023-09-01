import 'package:get/get.dart';

import '../controllers/create_expense_category_controller.dart';

class CreateExpenseCategoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateExpenseCategoryController>(
      () => CreateExpenseCategoryController(),
    );
  }
}
