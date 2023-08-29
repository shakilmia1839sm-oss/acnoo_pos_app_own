import 'package:get/get.dart';

import '../controllers/return_sales_report_controller.dart';

class ReturnSalesReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReturnSalesReportController>(
      () => ReturnSalesReportController(),
    );
  }
}
