import 'package:get/get.dart';

import '../controllers/create_income_controller.dart';

class CreateIncomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateIncomeController>(
      () => CreateIncomeController(),
    );
  }
}
