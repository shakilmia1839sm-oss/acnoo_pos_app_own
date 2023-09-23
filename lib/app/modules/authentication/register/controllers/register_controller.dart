import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../services/api_services/api_const.dart';
import '../../../../shared_controller/form_validation_controller.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';

class RegisterController extends GetxController {
  final GetStorage box = GetStorage();
  //For Logo Resizing
  final logoSize = AcnooLogo();

  //For Validation
  final formController = Get.put<AcnooFormController>(AcnooFormController());
  final GlobalKey<FormState> regFormKey = GlobalKey<FormState>();

  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  final apiConf = AcnooAppApi();

  Future<Map<String, dynamic>?> handleRegistration({
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      Map<String, dynamic>? responseData;

      http.Response response = await http.post(
        Uri.parse(apiConf.baseUrl + apiConf.userRegister),
        body: {
          'email': email,
          'password': password,
          'password_confirmation': confirmPassword,
        },
      );

      if (response.statusCode == 200) {
        responseData = jsonDecode(response.body);
      }

      return {
        'statusCode': response.statusCode,
        'responseData': responseData,
      };
    } catch (e) {
      if (e is http.Response) {
        print(e.statusCode);
      }
      return {
        'statusCode': -1,
        'responseData': null,
      };
    }
  }

  RxBool savePassword = false.obs;
  Future<void> handleSavePassword() async {
    if (savePassword.value) {
      await box.write('savedEmail', emailController.text);
      await box.write('savedPassword', confirmPasswordController.text);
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
              confirmPassword: confirmPasswordController.text,
            );
          },
          loadingWidget: loadingWidget,
          opacity: 0.35,
          opacityColor: AcnooAppColors.k02,
        );
        if (result != null) {
          int statusCode = result['statusCode'];

          if (statusCode >= 200 && statusCode <= 299) {
            await handleSavePassword().then(
              (value) => Get.dialog(
                popupWidget,
                barrierDismissible: false,
              ),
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
