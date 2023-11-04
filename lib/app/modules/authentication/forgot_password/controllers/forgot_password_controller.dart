import 'dart:convert';

import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:electronics_pos/services/api_services/api_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController emailEditingController =
      TextEditingController();

  final apiConfig = AcnooAppApi();
  final GetStorage box = GetStorage();

  void handleEmailSubmit({
    required BuildContext context,
    Widget? loadingWidget,
    required Widget statusDialog,
  }) async {
    if (formKey.currentState!.validate()) {
      Get.showOverlay(
        asyncFunction: () async {
          try {
            http.Response response = await http.post(
              Uri.parse(apiConfig.baseUrl + apiConfig.forgotPassword),
              headers: {"Accept": "application/json"},
              body: {'email': emailEditingController.text},
            );
            if (response.statusCode == 200) {
              await box.remove('savedPassword');
              Get.dialog(
                statusDialog,
                barrierDismissible: false,
              );
            } else {
              showScaffoldToast(
                context: context,
                message: jsonDecode(response.body)['message'],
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
    }
  }

  @override
  void onClose() {
    emailEditingController.dispose();
    super.onClose();
  }
}
