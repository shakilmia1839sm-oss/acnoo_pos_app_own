import 'package:get/get.dart';

import '../controllers/ledger_list_controller.dart';

class LedgerListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LedgerListController>(
      () => LedgerListController(),
    );
  }
}
