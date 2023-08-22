import 'package:get/get.dart';

import '../controllers/sales_list_controller.dart';

class SalesListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SalesListController>(
      () => SalesListController(),
    );
  }
}
