import 'package:get/get.dart';

import '../controllers/add_purchase_return_controller.dart';

class AddPurchaseReturnBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddPurchaseReturnController>(
      () => AddPurchaseReturnController(),
    );
  }
}
