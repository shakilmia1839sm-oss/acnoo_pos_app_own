import 'package:get/get.dart';

import '../controllers/user_settings_controller.dart';

class UserSettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserSettingsController>(
      () => UserSettingsController(),
    );
  }
}
