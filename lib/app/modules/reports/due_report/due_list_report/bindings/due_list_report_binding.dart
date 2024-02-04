import 'package:get/get.dart';

import '../controllers/due_list_report_controller.dart';

class DueListReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DueListReportController>(
      () => DueListReportController(),
    );
  }
}
