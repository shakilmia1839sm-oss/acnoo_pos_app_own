import 'package:get/get.dart';

import '../controllers/unit_list_controller.dart';

class UnitListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UnitListController>(
      () => UnitListController(),
    );
  }
}
