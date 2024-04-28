import 'package:get/get.dart';

import '../controllers/add_sale_return_controller.dart';

class AddSaleReturnBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddSaleReturnController>(
      () => AddSaleReturnController(),
    );
  }
}
