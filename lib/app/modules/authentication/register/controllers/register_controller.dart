import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../services/api_services/api_const.dart';
import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../../data/auth/user_authentication_provider.dart';
import '../../../../shared_controller/form_validation_controller.dart';
import '../../../../widgets/constants.dart';

class RegisterController extends GetxController {
  //--------Providers--------//
  final userAuthProvider = UserAuthenticationProvider();
  final _box = Get.find<AcnooLocalStorageService>();
  //--------Providers--------//

  //For Logo Resizing
  final logoSize = AcnooLogo();

  //For Validation
  final formController = Get.put<AcnooFormController>(AcnooFormController());
  final GlobalKey<FormState> regFormKey = GlobalKey<FormState>();

  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;

  final apiConf = AcnooAppApi();

  RxBool savePassword = false.obs;
  Future<void> handleSavePassword() async {
    if (savePassword.value) {
      await _box.writeData('savedEmail', emailController.text);
      await _box.writeData('savedPassword', confirmPasswordController.text);
    }
    return;
  }

  //Registration Form Submit
  void regSubmit({required Widget popupWidget, Widget? loadingWidget}) =>
      Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result =
              await userAuthProvider.userRegistration(
            email: emailController.text,
            password: passwordController.text,
            confirmPassword: confirmPasswordController.text,
          );

          if (result == null) {
            showScaffoldToast(
              context: Get.context!,
              message: 'Something went wrong. Please try again',
            );
          } else {
            int statusCode = result['statusCode'];
            if (statusCode != 200) {
              showScaffoldToast(
                context: Get.context!,
                message: result['data']['message'],
              );
            } else {
              handleSavePassword().then(
                (value) => Get.dialog(
                  popupWidget,
                  barrierDismissible: false,
                ),
              );
            }
          }
        },
        loadingWidget: loadingWidget,
      );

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
