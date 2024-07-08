import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../services/api_services/api_const.dart';
import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../../data/auth/user_authentication_provider.dart';
import '../../../../widgets/common_widgets.dart';

class ForgotPasswordController extends GetxController {
  //--------Providers--------//
  final userAuthProvider = UserAuthenticationProvider();
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();
  //--------Providers--------//

  //-------------Form Field Props--------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController emailEditingController =
      TextEditingController();
  //-------------Form Field Props--------------//

  final apiConfig = AcnooAppApi();
  final GetStorage box = GetStorage();

  void handleEmailSubmit({
    Widget? loadingWidget,
    required Widget verificationWidget,
  }) =>
      Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? _result = await userAuthProvider.forgotPassword(
            userEmail: emailEditingController.text,
          );

          if (_result == null) {
            showScaffoldToast(
              context: Get.context!,
              message: 'Something went wrong. Please try again',
            );
            return;
          }

          final statusCode = _result['statusCode'];
          if (statusCode != 200) {
            return showScaffoldToast(
              context: Get.context!,
              message: _result['data']?['message'] ?? 'Unknown error occured',
            );
          } else {
            await _box.deleteData(storageKeys.savedPassword);
            Get.dialog(
              verificationWidget,
              barrierDismissible: false,
            );
          }
        },
        loadingWidget: loadingWidget,
      );

  //-------------User Verification Function--------------//
  Future<String?> handleVerify({
    Widget? loadingWidget,
    required Widget popupWidget,
    required String otpCode,
  }) async {
    var _error = await Get.showOverlay<String?>(
      asyncFunction: () async {
        Map<String, dynamic>? result =
            await userAuthProvider.verifyResetPassOTP(
          email: emailEditingController.text,
          otpCode: otpCode,
        );

        if (result != null) {
          int statusCode = result['statusCode'];
          if (statusCode != 200) {
            return result['data']?['message']?['message'].toString() ?? '';
            // showScaffoldToast(
            //   context: Get.context!,
            //   message: result['data']['message']['message'].toString(),
            // );
          } else {
            Get.close(1);
            Get.offAndToNamed(
              '/new-password',
              arguments: {'userEmail': emailEditingController.text},
            );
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
