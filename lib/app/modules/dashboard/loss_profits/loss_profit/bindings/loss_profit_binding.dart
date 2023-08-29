import 'package:get/get.dart';

import '../controllers/loss_profit_controller.dart';

class LossProfitBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LossProfitController>(
      () => LossProfitController(),
    );
  }
}
