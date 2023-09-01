import 'package:get/get.dart';

import '../controllers/parties_list_controller.dart';

class PartiesListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PartiesListController>(
      () => PartiesListController(),
    );
  }
}
