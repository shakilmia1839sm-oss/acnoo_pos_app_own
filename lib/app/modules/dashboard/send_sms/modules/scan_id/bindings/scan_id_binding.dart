import 'package:get/get.dart';

import '../controllers/scan_id_controller.dart';

class ScanIdBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ScanIdController>(
      () => ScanIdController(),
    );
  }
}
