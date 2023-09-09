import 'package:get/get.dart';

import '../controllers/topup_status_controller.dart';

class TopupStatusBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TopupStatusController>(
      () => TopupStatusController(),
    );
  }
}
