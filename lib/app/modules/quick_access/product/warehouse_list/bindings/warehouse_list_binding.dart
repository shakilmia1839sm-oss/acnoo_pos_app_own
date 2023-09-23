import 'package:get/get.dart';

import '../controllers/warehouse_list_controller.dart';

class WarehouseListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WarehouseListController>(
      () => WarehouseListController(),
    );
  }
}
