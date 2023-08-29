import 'package:get/get.dart';

import '../controllers/loss_profit_info_controller.dart';

class LossProfitInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LossProfitInfoController>(
      () => LossProfitInfoController(),
    );
  }
}
