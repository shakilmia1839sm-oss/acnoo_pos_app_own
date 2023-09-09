import 'package:get/get.dart';

import '../controllers/topup_loading_controller.dart';

class TopupLoadingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TopupLoadingController>(
      () => TopupLoadingController(),
    );
  }
}
