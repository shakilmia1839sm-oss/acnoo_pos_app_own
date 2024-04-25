import 'package:get/get.dart';

import '../controllers/return_list_controller.dart';

class ReturnListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReturnListController>(
      () => ReturnListController(),
    );
  }
}
