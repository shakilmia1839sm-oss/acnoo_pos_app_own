import 'package:get/get.dart';

import '../controllers/buy_sms_controller.dart';

class BuySmsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BuySmsController>(
      () => BuySmsController(),
    );
  }
}
