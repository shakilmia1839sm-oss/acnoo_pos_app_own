import 'package:get/get.dart';

import '../controllers/stock_transfer_controller.dart';

class StockTransferBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StockTransferController>(
      () => StockTransferController(),
    );
  }
}
