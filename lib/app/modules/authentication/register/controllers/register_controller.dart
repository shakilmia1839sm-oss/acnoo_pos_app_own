import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../services/api_services/api_const.dart';
import '../../../../shared_controller/form_validation_controller.dart';
import '../../../../widgets/common_widgets.dart';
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
      return {
        'statusCode': response.statusCode,
        'responseData': response.data,
      };
    } on dio.DioException catch (e) {
      return {
        'statusCode': e.response?.statusCode,
        'responseData': null,
      };
    }
  }

  //Submit
  void regSubmit({required Widget popupWidget, Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    if (hasConnection) {
      if (regFormKey.currentState!.validate()) {
        Map<String, dynamic>? result = await Get.showOverlay(
          asyncFunction: () async {
            return await handleRegistration(
                email: emailController.text,
                password: passwordController.text,
                confirmPassword: confirmPasswordController.text);
          },
          loadingWidget: loadingWidget,
        );
        if (result != null) {
          int statusCode = result['statusCode'];

          if (statusCode >= 200 && statusCode <= 299) {
            Get.dialog(
              popupWidget,
              barrierDismissible: false,
            );
          } else if (statusCode >= 300 && statusCode <= 399) {
            showScaffoldToast(
                context: Get.context!, message: 'Email address already taken');
          }
        }
      }
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'No Internet Connection',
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
