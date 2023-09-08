import 'package:get/get.dart';

import '../controllers/topup_type_controller.dart';

class TopupTypeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TopupTypeController>(
      () => TopupTypeController(),
    );
  }
}
