import 'package:get/get.dart';

import '../controllers/cashflow_report_controller.dart';

class CashflowReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CashflowReportController>(
      () => CashflowReportController(),
    );
  }
}
