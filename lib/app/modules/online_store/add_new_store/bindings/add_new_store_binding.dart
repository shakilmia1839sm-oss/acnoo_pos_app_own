import 'package:get/get.dart';

import '../controllers/add_new_store_controller.dart';

class AddNewStoreBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddNewStoreController>(
      () => AddNewStoreController(),
    );
  }
}
