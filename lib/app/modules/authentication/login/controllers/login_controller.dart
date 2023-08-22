import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../shared_controller/form_validation_controller.dart';
import '../../../../widgets/constants.dart';

class LoginController extends GetxController {
  final logoSize = AcnooLogo();

  late TextEditingController emailController;
  late TextEditingController passwordController;

  //For Validation
  final formController = Get.put<AcnooFormController>(AcnooFormController());
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();

  //Submit
  void loginSubmit() {
    if (loginFormKey.currentState!.validate()) {
      Get.offAllNamed('/home');
    }
  }

  @override
  void onInit() {
    super.onInit();
    //For Logo Resizing
    logoSize.changeSize();

    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void onClose() {
    super.onClose();

    emailController.dispose();
    passwordController.dispose();
  }
}
