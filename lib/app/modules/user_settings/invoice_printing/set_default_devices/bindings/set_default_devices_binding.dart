import 'package:get/get.dart';

import '../controllers/set_default_devices_controller.dart';

class SetDefaultDevicesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SetDefaultDevicesController>(
      () => SetDefaultDevicesController(),
    );
  }
}
