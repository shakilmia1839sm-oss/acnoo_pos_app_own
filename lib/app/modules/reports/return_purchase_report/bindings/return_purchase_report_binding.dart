import 'package:get/get.dart';

import '../controllers/return_purchase_report_controller.dart';

class ReturnPurchaseReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReturnPurchaseReportController>(
      () => ReturnPurchaseReportController(),
    );
  }
}
