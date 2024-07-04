import 'package:get/get.dart';

import '../controllers/cash_transaction_report_controller.dart';

class CashTransactionReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CashTransactionReportController>(
      () => CashTransactionReportController(),
    );
  }
}
