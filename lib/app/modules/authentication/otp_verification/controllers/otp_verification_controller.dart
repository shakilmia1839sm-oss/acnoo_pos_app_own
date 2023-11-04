import 'dart:async';
import 'dart:convert';

import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../services/api_services/api_const.dart';
import '../../../../widgets/common_widgets.dart';

class OtpVerificationController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();
  late Timer timer;

  RxString userEmail = RxString('');
  final apiConf = AcnooAppApi();

  Future<Map<String, dynamic>?> handleUserVerification(
      {required String email, required String otpCode}) async {
    try {
      http.Response response = await http.post(
        Uri.parse(apiConf.baseUrl + apiConf.otpVerification),
        body: {
          "email": email,
          "otp": otpCode,
        },
      );
      print(response.statusCode);
      return {
        "statusCode": response.statusCode,
        "responseData": jsonDecode(response.body),
      };
    } on http.ClientException catch (e) {
      return {
        "statusCode": e.message,
        "responseData": null,
      };
    }
  }

  Future<Map<String, dynamic>?> handleResetVerification(
      {required String otpCode}) async {
    try {
      http.Response response = await http.post(
        Uri.parse(apiConf.baseUrl + "/verify-reset-otp"),
        body: {
          "otp": otpCode,
        },
      );
      return {
        "statusCode": response.statusCode,
        "responseData": jsonDecode(response.body),
      };
    } on http.ClientException catch (e) {
      return {
        "statusCode": e.message,
        "responseData": null,
      };
    }
  }

  Future<Map<String, dynamic>?> handleResendOtp() async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;
    if (hasConnection) {
      try {
        http.Response response = await http.post(
          Uri.parse(apiConf.baseUrl + '/user-otp-resend'),
          body: {
            "email": userEmail.value,
          },
        );

        print(response.statusCode);

        return {
          "statusCode": response.statusCode,
          "responseData": jsonDecode(response.body),
        };
      } on http.ClientException catch (e) {
        return {
          "statusCode": e.message,
          "responseData": null,
        };
      }
    } else {
      showScaffoldToast(
          context: Get.context!, message: 'No Internet Connection');
    }
    return null;
  }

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

  void handleVerify(
      {Widget? loadingWidget, required Widget popupWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;
    bool fromResetPassword = Get.arguments['resetPassword'] ?? false;
    print(fromResetPassword);

    if (formKey.currentState!.validate()) {
      if (hasConnection) {
        Map<String, dynamic>? result = await Get.showOverlay(
          asyncFunction: () async {
            if (fromResetPassword) {
              return await handleResetVerification(
                otpCode: otpController.text,
              );
            } else {
              return await handleUserVerification(
                email: userEmail.value,
                otpCode: otpController.text,
              );
            }
          },
          loadingWidget: loadingWidget,
          opacity: 0.35,
          opacityColor: AcnooAppColors.k02,
        );
        if (result != null) {
          int statusCode = result['statusCode'];
          if (statusCode == 200) {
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
          } else if (statusCode == 401) {
            showScaffoldToast(
              context: Get.context!,
              message: 'Incorrect Code',
            );
          }
        }
      } else {
        showScaffoldToast(
          context: Get.context!,
          message: 'No Internet Connection',
        );
      }
    }
  }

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
