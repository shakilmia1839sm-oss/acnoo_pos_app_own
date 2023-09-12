import 'package:dio/dio.dart' as dio;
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
  late TextEditingController emailController;
  late TextEditingController passwordController;

  final GetStorage box = GetStorage();
  final InternetConnectionChecker connectionChecker =
      InternetConnectionChecker();
  final dio.Dio dioClient = dio.Dio();
  final apiConf = AcnooAppApi();

  Future<Map<String, dynamic>> handleLogin(
      {required String email, required String password}) async {
    try {
      dio.Response response = await dioClient.post(
        apiConf.baseUrl + apiConf.userLogin,
        data: {
          'email': email,
          'password': password,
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

  void loginSubmit({Widget? loadingWidget}) async {
    bool hasConnection = await connectionChecker.hasConnection;

    if (hasConnection) {
      if (loginFormKey.currentState!.validate()) {
        Map<String, dynamic>? result =
            await Get.showOverlay<Map<String, dynamic>?>(
          asyncFunction: () async {
            return await handleLogin(
              email: emailController.text,
              password: passwordController.text,
            );
          },
          loadingWidget: loadingWidget,
        );

        if (result != null) {
          int statusCode = result['statusCode'];

          if (statusCode == 200) {
            await box
                .write('jwt', result['responseData']['data']['token'])
                .then(
                  (value) => Get.offAllNamed('/home'),
                );
          } else if (statusCode == 401) {
            showScaffoldToast(
              context: Get.context!,
              message: 'Email or Password is incorrect',
            );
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

  @override
  void onInit() {
    super.onInit();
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
