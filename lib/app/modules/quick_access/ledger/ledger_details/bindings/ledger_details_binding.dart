import 'package:get/get.dart';

import '../controllers/ledger_details_controller.dart';

class LedgerDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LedgerDetailsController>(
      () => LedgerDetailsController(),
    );
  }
}
