import 'package:get/get.dart';

import '../controllers/item_wise_discount_report_controller.dart';

class ItemWiseDiscountReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ItemWiseDiscountReportController>(
      () => ItemWiseDiscountReportController(),
    );
  }
}
