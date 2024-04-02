import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../../data/auth/user_authentication_provider.dart';
import '../../../../shared_controller/form_validation_controller.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../data/business/business_settings/business_settings_repo.dart';

class SignupWithEmailController extends GetxController {
  //-------------Other Dependency--------------//
  final formController = Get.put<AcnooFormController>(AcnooFormController());
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();
  final _businessSettings = Get.find<BusinessSettingsRepository>();
  //-------------Other Dependency--------------//

  //--------Providers--------//
  final userAuthProvider = UserAuthenticationProvider();
  //--------Providers--------//

  //-------------Form Field Props--------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController emailController = TextEditingController();
  late final TextEditingController passwordController = TextEditingController();
  RxBool isTCAccepted = RxBool(false);
  //-------------Form Field Props--------------//

  //-------------User Registration Function--------------//
  void regSubmit({
    required Widget verificationWidget,
    Widget? loadingWidget,
  }) =>
      Get.showOverlay(
        asyncFunction: () async {
          final result = await userAuthProvider.userRegistration(
            email: emailController.text,
            password: passwordController.text,
            confirmPassword: passwordController.text,
          );

          if (result == null) {
            showScaffoldToast(
              context: Get.context!,
              message: 'Something went wrong. Please try again',
            );
            return;
          }

          final statusCode = result['statusCode'];
          if (statusCode != 200) {
            showScaffoldToast(
              context: Get.context!,
              message: result['data']['message'],
            );
            return;
          }

          Get.dialog(
            verificationWidget,
            barrierDismissible: false,
          );
        },
        loadingWidget: loadingWidget,
      );
  //-------------User Registration Function--------------//

  //-------------User Verification Function--------------//
  Future<String?> handleVerify({
    Widget? loadingWidget,
    required Widget popupWidget,
    required String otpCode,
  }) async {
    var _error = await Get.showOverlay<String?>(
      asyncFunction: () async {
        Map<String, dynamic>? result =
            await userAuthProvider.handleUserVerification(
          email: emailController.text,
          otpCode: otpCode,
        );

        if (result != null) {
          int statusCode = result['statusCode'];

          if (statusCode == 401) {
            return 'Invalid OTP';
          } else if (statusCode != 200) {
            return result['data']?['message']?['message']?.toString() ??
                'Unknown error occured, please try again';
          } else {
            final _token = result['data']['data']['token'];
            _businessSettings.token = _token;
            _box.writeData(storageKeys.bearerToken, _token);
            await _businessSettings.getBusinessSettings().then((_) {
              Get.close(1);
              Get.offAndToNamed('/profile-setup');
            });
          }
        }
        return null;
      },
      loadingWidget: loadingWidget,
    );
    return _error;
  }
  //-------------User Verification Function--------------//
}
