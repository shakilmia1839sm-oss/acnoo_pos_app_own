import 'package:get/get.dart';

import '../controllers/signup_with_email_controller.dart';

class SignupWithEmailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignupWithEmailController>(
      () => SignupWithEmailController(),
    );
  }
}
