import 'package:get/get.dart';

import '../controllers/item_detail_report_controller.dart';

class ItemDetailReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemDetailReportController>(
      () => ItemDetailReportController(),
    );
  }
}
