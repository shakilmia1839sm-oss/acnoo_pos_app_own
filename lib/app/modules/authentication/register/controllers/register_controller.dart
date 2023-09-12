import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

import '../../../../../services/api_services/api_const.dart';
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

  final dio.Dio dioClient = dio.Dio();
  final apiConf = AcnooAppApi();

  Future<Map<String, dynamic>?> handleRegistration({
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      dio.Response response = await dioClient.post(
        apiConf.baseUrl + apiConf.userRegister,
        data: {
          'email': email,
          'password': password,
          'password_confirmation': confirmPassword,
        },
        options: dio.Options(
          headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        ),
      );
      print(response.data);
    } on dio.DioException catch (e) {
      print(e);
    }
  }

  //Submit
  void regSubmit(Widget popupWidget) {
    if (regFormKey.currentState!.validate()) {
      handleRegistration(
        email: emailController.text,
        password: passwordController.text,
        confirmPassword: confirmPasswordController.text,
      );
      // Get.dialog(
      //   popupWidget,
      //   barrierDismissible: false,
      //   transitionDuration: Duration(milliseconds: 200),
      //   transitionCurve: Curves.easeInOut,
      // );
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
