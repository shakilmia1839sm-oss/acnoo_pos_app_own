import 'package:get/get.dart';

import '../controllers/create_expense_controller.dart';

class CreateExpenseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateExpenseController>(
      () => CreateExpenseController(),
    );
  }
}
