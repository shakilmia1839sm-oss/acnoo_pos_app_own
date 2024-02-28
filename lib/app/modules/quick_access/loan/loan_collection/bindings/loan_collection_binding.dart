import 'package:get/get.dart';

import '../controllers/loan_collection_controller.dart';

class LoanCollectionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoanCollectionController>(
      () => LoanCollectionController(),
    );
  }
}
