import 'package:get/get.dart';

import '../controllers/add_return_controller.dart';

class AddReturnBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddReturnController>(
      () => AddReturnController(),
    );
  }
}
