import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../services/api_services/api_const.dart';
import '../../../../data/auth/user_authentication_provider.dart';
import '../../../../shared_controller/form_validation_controller.dart';

class NewPasswordController extends GetxController {
  //--------Providers--------//
  final formController = Get.put<AcnooFormController>(AcnooFormController());
  final userAuthProvider = UserAuthenticationProvider();
  //--------Providers--------//

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController passwordController = TextEditingController();
  late final TextEditingController confirmPasswordController =
      TextEditingController();

  final apiConfig = AcnooAppApi();
  void handleChangingPassword({
    Widget? loadingWidget,
    required Widget statusWidget,
  }) =>
      Get.showOverlay(
        asyncFunction: () async {
          final String _userEmail = Get.arguments["userEmail"] ?? "";

          Map<String, dynamic>? _result =
              await userAuthProvider.createNewPassword(
            userEmail: _userEmail,
            password: passwordController.text,
            confirmPassword: confirmPasswordController.text,
          );

          if (_result == null) {
            showScaffoldToast(
              context: Get.context!,
              message: 'Something went wrong. Please try again',
            );
            return;
          }

          int _statusCode = _result['statusCode'];
          if (_statusCode != 200) {
            showScaffoldToast(
              context: Get.context!,
              message: _result['data']['message']['message'],
            );
          } else {
            Get.dialog(
              statusWidget,
              barrierDismissible: false,
            );
          }
        },
        loadingWidget: loadingWidget,
      );
}
