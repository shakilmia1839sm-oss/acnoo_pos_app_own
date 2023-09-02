import 'package:get/get.dart';

import '../controllers/add_designation_controller.dart';

class AddDesignationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddDesignationController>(
      () => AddDesignationController(),
    );
  }
}
