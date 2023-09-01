import 'package:get/get.dart';

import '../controllers/due_collection_controller.dart';

class DueCollectionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DueCollectionController>(
      () => DueCollectionController(),
    );
  }
}
