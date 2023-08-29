import 'package:get/get.dart';

import '../controllers/income_category_report_controller.dart';

class IncomeCategoryReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IncomeCategoryReportController>(
      () => IncomeCategoryReportController(),
    );
  }
}
