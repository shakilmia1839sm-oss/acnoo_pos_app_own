import 'dart:convert';

import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/services/api_services/api_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../shared_controller/form_validation_controller.dart';

class NewPasswordController extends GetxController {
  //For Validation
  final formController = Get.put<AcnooFormController>(AcnooFormController());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController passwordController = TextEditingController();
  late final TextEditingController confirmPasswordController =
      TextEditingController();

  final apiConfig = AcnooAppApi();
  Future<void> handleChangingPassword({
    required BuildContext context,
    Widget? loadingWidget,
    required Widget statusWidget,
  }) async {
    final String otp = Get.arguments["otp"] ?? "";
    final bool hasConnection = await InternetConnectionChecker().hasConnection;
    if (formKey.currentState!.validate()) {
      if (hasConnection) {
        Get.showOverlay(
          asyncFunction: () async {
            try {
              http.Response response = await http.post(
                Uri.parse(apiConfig.baseUrl + apiConfig.resetPassword),
                headers: {"Accept": "application/json"},
                body: {
                  "otp": otp,
                  "password": passwordController.text,
                  "password_confirmation": confirmPasswordController.text,
                },
              );
              if (response.statusCode == 200) {
                Get.dialog(
                  statusWidget,
                  barrierDismissible: false,
                );
              } else {
                showScaffoldToast(
                  context: context,
                  message: jsonDecode(response.body)["message"],
                );
              }
            } on http.ClientException catch (e) {
              showScaffoldToast(
                context: context,
                message: e.message,
              );
            }
          },
          loadingWidget: loadingWidget,
        );
      } else {
        showScaffoldToast(
          context: context,
          message: "No internet connection",
        );
      }
    }
  }

  @override
  void onClose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
