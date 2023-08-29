import 'package:get/get.dart';

import '../controllers/all_parties_report_controller.dart';

class AllPartiesReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AllPartiesReportController>(
      () => AllPartiesReportController(),
    );
  }
}
