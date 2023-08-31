import 'package:get/get.dart';

import '../controllers/manage_store_order_controller.dart';

class ManageStoreOrderBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ManageStoreOrderController>(
      () => ManageStoreOrderController(),
    );
  }
}
