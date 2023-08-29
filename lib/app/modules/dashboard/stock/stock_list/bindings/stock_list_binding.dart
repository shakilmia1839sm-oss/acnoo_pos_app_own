import 'package:get/get.dart';

import '../controllers/stock_list_controller.dart';

class StockListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StockListController>(
      () => StockListController(),
    );
  }
}
