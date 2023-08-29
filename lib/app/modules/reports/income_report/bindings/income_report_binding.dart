import 'package:get/get.dart';

import '../controllers/income_report_controller.dart';

class IncomeReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IncomeReportController>(
      () => IncomeReportController(),
    );
  }
}
