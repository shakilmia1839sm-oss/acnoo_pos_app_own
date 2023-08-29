import 'package:get/get.dart';

import '../controllers/expense_category_report_controller.dart';

class ExpenseCategoryReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ExpenseCategoryReportController>(
      () => ExpenseCategoryReportController(),
    );
  }
}
