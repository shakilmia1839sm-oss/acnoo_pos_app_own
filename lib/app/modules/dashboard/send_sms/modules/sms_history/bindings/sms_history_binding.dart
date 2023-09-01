import 'package:get/get.dart';

import '../controllers/sms_history_controller.dart';

class SmsHistoryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SmsHistoryController>(
      () => SmsHistoryController(),
    );
  }
}
