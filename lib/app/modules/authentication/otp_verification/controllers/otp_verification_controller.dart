import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../services/api_services/api_const.dart';
import '../../../../data/auth/user_authentication_provider.dart';
import '../../../../widgets/common_widgets.dart';

class OtpVerificationController extends GetxController {
  //--------Providers--------//
  final userAuthProvider = UserAuthenticationProvider();
  //--------Providers--------//

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();
  late Timer timer;

  RxString userEmail = RxString('');
  final apiConf = AcnooAppApi();

  RxInt remainingSeconds = RxInt(150);
  void updateRemainingTime() {
    timer = Timer.periodic(
      Duration(seconds: 1),
      (timer) {
        if (remainingSeconds.value > 0) {
          remainingSeconds.value--;
        } else {
          timer.cancel();
        }
      },
    );
  }

  void handleVerify({
    Widget? loadingWidget,
    required Widget popupWidget,
  }) =>
      Get.showOverlay(
        asyncFunction: () async {
          bool fromResetPassword = Get.arguments['resetPassword'] ?? false;
          Map<String, dynamic>? result = fromResetPassword
              ? await userAuthProvider.verifyResetPassOTP(
                  email: '',
                  otpCode: otpController.text,
                )
              : await userAuthProvider.handleUserVerification(
                  email: userEmail.value,
                  otpCode: otpController.text,
                );

          if (result != null) {
            int statusCode = result['statusCode'];
            if (statusCode != 200) {
              showScaffoldToast(
                context: Get.context!,
                message: result['data']['message']['message'].toString(),
              );
            } else {
              if (fromResetPassword) {
                Get.offNamed(
                  '/new-password',
                  arguments: {
                    "otp": otpController.text,
                  },
                );
              } else {
                Get.dialog(
                  popupWidget,
                  barrierDismissible: false,
                );
              }
            }
          }
        },
        loadingWidget: loadingWidget,
      );

  @override
  void onInit() {
    userEmail.value = Get.arguments['userEmail'];
    updateRemainingTime();
    super.onInit();
  }

  @override
  void onClose() {
    timer.cancel();
    super.onClose();
  }
}
