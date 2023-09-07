import 'package:get/get.dart';

import '../controllers/topup_amount_controller.dart';

class TopupAmountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TopupAmountController>(
      () => TopupAmountController(),
    );
  }
}
