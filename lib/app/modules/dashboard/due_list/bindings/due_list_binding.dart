import 'package:get/get.dart';

import '../controllers/due_list_controller.dart';

class DueListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DueListController>(
      () => DueListController(),
    );
  }
}
