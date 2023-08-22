import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../shared_controller/form_validation_controller.dart';
import '../../../../widgets/constants.dart';

class RegisterController extends GetxController {
  //For Logo Resizing
  final logoSize = AcnooLogo();

  //For Validation
  final formController = Get.put<AcnooFormController>(AcnooFormController());
  final GlobalKey<FormState> regFormKey = GlobalKey<FormState>();

  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  //Submit
  void regSubmit(Widget popupWidget) {
    if (regFormKey.currentState!.validate()) {
      Get.dialog(
        popupWidget,
        barrierDismissible: false,
        transitionDuration: Duration(milliseconds: 200),
        transitionCurve: Curves.easeInOut,
      );
    }
  }

  //Navigate to Profile Setup Screen
  void goToProfileSetup() {
    Get.offAndToNamed('/profile-setup');
  }

  @override
  void onInit() {
    super.onInit();
    //For Logo Resizing
    logoSize.changeSize();

    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void onClose() {
    super.onClose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}
