import 'package:get/get.dart';

import '../controllers/received_loan_controller.dart';

class ReceivedLoanBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReceivedLoanController>(
      () => ReceivedLoanController(),
    );
  }
}
