import 'package:get/get.dart';

import '../controllers/your_package_controller.dart';

class YourPackageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<YourPackageController>(
      () => YourPackageController(),
    );
  }
}
