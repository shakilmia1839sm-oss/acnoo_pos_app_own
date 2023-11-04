import 'dart:convert';

import 'package:electronics_pos/app/data/user_info/user_info_model.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../services/api_services/api_const.dart';
import '../../../../shared_controller/form_validation_controller.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';

class LoginController extends GetxController {
  final logoSize = AcnooLogo();

  final formController = Get.put<AcnooFormController>(AcnooFormController());
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final GetStorage box = GetStorage();
  final InternetConnectionChecker connectionChecker =
      InternetConnectionChecker();
  final apiConf = AcnooAppApi();

  RxBool savePassword = false.obs;
  Future<void> handleSavePassword() async {
    if (savePassword.value) {
      await box.write('savedEmail', emailController.text);
      await box.write('savedPassword', passwordController.text);
    }
  }

  Future<Map<String, dynamic>?> handleLogin(
      {required String email, required String password}) async {
    try {
      Map<String, dynamic>? responseData;
      http.Response response = await http.post(
        Uri.parse(apiConf.baseUrl + apiConf.userLogin),
        body: {
          'email': email,
          'password': password,
        },
      );
      if (response.statusCode == 200) {
        await handleSavePassword();
        responseData = jsonDecode(response.body);
      }

      return {
        'statusCode': response.statusCode,
        'responseData': responseData,
      };
    } on http.ClientException catch (e) {
      print(e);
      return {
        'statusCode': e,
        'responseData': null,
      };
    }
  }

  Future<bool> checkIfProfileUpdated(String token) async {
    UserInfo? userInfo;
    try {
      http.Response response = await http.get(
        Uri.parse(apiConf.baseUrl + apiConf.userInfo),
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode == 200) {
        userInfo =
            UserInfo.fromJson(jsonDecode(response.body)['data']['user_info']);
        if (userInfo.business?.id == null) {
          return false;
        } else {
          return true;
        }
      }
    } on http.ClientException catch (e) {
      print(e);
    }
    return false;
  }

  Future<void> retriveSavedPassword() async {
    String savedEmail = await box.read('savedEmail') ?? '';
    String savedPassword = await box.read('savedPassword') ?? '';

    if (savedEmail.isNotEmpty && savedPassword.isNotEmpty) {
      savePassword(true);
    }

    if (savedEmail.isNotEmpty && savedPassword.isNotEmpty) {
      emailController.text = savedEmail;
      passwordController.text = savedPassword;
    }
  }

  void loginSubmit({Widget? loadingWidget}) async {
    bool hasConnection = await connectionChecker.hasConnection;

    if (!hasConnection) {
      showScaffoldToast(
        context: Get.context!,
        message: 'No Internet Connection',
      );
      return;
    }

    if (!loginFormKey.currentState!.validate()) {
      return;
    }

    Get.showOverlay(
      asyncFunction: () async {
        try {
          Map<String, dynamic>? result = await handleLogin(
            email: emailController.text,
            password: passwordController.text,
          );

          if (result == null) {
            return;
          }

          int statusCode = result['statusCode'];

          if (statusCode == 200) {
            String jwt = result['responseData']['data']['token'];

            bool isProfileCompleted = await checkIfProfileUpdated(jwt);

            await box.write('jwt', result['responseData']['data']['token']);
            await box.write('isProfileCompleted', isProfileCompleted);

            Get.offAllNamed(isProfileCompleted ? '/home' : '/profile-setup');
          } else if (statusCode == 401) {
            showScaffoldToast(
              context: Get.context!,
              message: 'Email or Password is incorrect',
            );
          }
        } catch (e) {
          showScaffoldToast(
            context: Get.context!,
            message: 'An unexpected error occurred',
          );
        }
      },
      loadingWidget: loadingWidget,
      opacity: 0.35,
      opacityColor: AcnooAppColors.k02,
    );
  }

  @override
  void onInit() async {
    logoSize.changeSize();
    await retriveSavedPassword();

    super.onInit();
  }
}
