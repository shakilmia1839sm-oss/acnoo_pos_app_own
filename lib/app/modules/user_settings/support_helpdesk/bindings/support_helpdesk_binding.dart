import 'package:get/get.dart';

import '../controllers/support_helpdesk_controller.dart';

class SupportHelpdeskBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SupportHelpdeskController>(
      () => SupportHelpdeskController(),
    );
  }
}
