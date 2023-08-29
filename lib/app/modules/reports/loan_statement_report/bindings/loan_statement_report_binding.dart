import 'package:get/get.dart';

import '../controllers/loan_statement_report_controller.dart';

class LoanStatementReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoanStatementReportController>(
      () => LoanStatementReportController(),
    );
  }
}
