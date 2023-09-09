import 'package:get/get.dart';

import '../controllers/confirm_topup_controller.dart';

class ConfirmTopupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ConfirmTopupController>(
      () => ConfirmTopupController(),
    );
  }
}
