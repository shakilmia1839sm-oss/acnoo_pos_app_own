import 'package:get/get.dart';

import '../controllers/purchase_report_controller.dart';

class PurchaseReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PurchaseReportController>(
      () => PurchaseReportController(),
    );
  }
}
