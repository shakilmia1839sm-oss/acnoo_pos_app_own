import 'package:get/get.dart';

import '../controllers/loss_profit_report_controller.dart';

class LossProfitReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LossProfitReportController>(
      () => LossProfitReportController(),
    );
  }
}
