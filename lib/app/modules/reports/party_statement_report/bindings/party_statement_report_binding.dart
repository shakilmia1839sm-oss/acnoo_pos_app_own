import 'package:get/get.dart';

import '../controllers/party_statement_report_controller.dart';

class PartyStatementReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PartyStatementReportController>(
      () => PartyStatementReportController(),
    );
  }
}
