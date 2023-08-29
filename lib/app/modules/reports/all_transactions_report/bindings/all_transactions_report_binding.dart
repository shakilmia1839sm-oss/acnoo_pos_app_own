import 'package:get/get.dart';

import '../controllers/all_transactions_report_controller.dart';

class AllTransactionsReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllTransactionsReportController>(
      () => AllTransactionsReportController(),
    );
  }
}
