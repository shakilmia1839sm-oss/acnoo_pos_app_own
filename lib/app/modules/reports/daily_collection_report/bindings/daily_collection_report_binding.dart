import 'package:get/get.dart';

import '../controllers/daily_collection_report_controller.dart';

class DailyCollectionReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DailyCollectionReportController>(
      () => DailyCollectionReportController(),
    );
  }
}
