import 'package:get/get.dart';

import '../controllers/signup_with_phone_controller.dart';

class SignupWithPhoneBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignupWithPhoneController>(
      () => SignupWithPhoneController(),
    );
  }
}
