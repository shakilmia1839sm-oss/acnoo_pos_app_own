import 'package:get/get.dart';

import '../controllers/invoice_print_setting_controller.dart';

class InvoicePrintSettingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InvoicePrintSettingController>(
      () => InvoicePrintSettingController(),
    );
  }
}
