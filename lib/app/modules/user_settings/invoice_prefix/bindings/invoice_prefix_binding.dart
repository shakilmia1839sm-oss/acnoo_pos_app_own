import 'package:get/get.dart';

import '../controllers/invoice_prefix_controller.dart';

class InvoicePrefixBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<InvoicePrefixController>(
      () => InvoicePrefixController(),
    );
  }
}
