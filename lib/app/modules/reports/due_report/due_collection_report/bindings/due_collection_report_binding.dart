import 'package:get/get.dart';

import '../controllers/due_collection_report_controller.dart';

class DueCollectionReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DueCollectionReportController>(
      () => DueCollectionReportController(),
    );
  }
}
