import 'package:get/get.dart';

import '../controllers/all_online_store_item_controller.dart';

class AllOnlineStoreItemBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllOnlineStoreItemController>(
      () => AllOnlineStoreItemController(),
    );
  }
}
