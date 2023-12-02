import 'package:electronics_pos/app/data/auth/login_response_model.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../services/api_services/api_const.dart';
import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../../data/auth/user_authentication_provider.dart';
import '../../../../shared_controller/form_validation_controller.dart';
import '../../../../widgets/constants.dart';

class LoginController extends GetxController {
  //--------Providers--------//
  final userAuthProvider = UserAuthenticationProvider();
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();
  //--------Providers--------//

  final logoSize = AcnooLogo();

  final formController = Get.put<AcnooFormController>(AcnooFormController());
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final apiConf = AcnooAppApi();

  RxBool savePassword = false.obs;
  Future<void> handleSavePassword() async {
    if (savePassword.value) {
      await _box.writeData('savedEmail', emailController.text);
      await _box.writeData('savedPassword', passwordController.text);
    }
  }

  Future<void> retriveSavedPassword() async {
    String savedEmail = await _box.readData<String>('savedEmail') ?? '';
    String savedPassword = await _box.readData<String>('savedPassword') ?? '';

    if (savedEmail.isNotEmpty || savedPassword.isNotEmpty) {
      savePassword(true);
    }

    if (savedEmail.isNotEmpty || savedPassword.isNotEmpty) {
      emailController.text = savedEmail;
      passwordController.text = savedPassword;
    }
  }

  void loginSubmit({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result = await userAuthProvider.userLogin(
            email: emailController.text,
            password: passwordController.text,
          );

          if (result != null) {
            int statusCode = result['statusCode'];
            if (statusCode != 200) {
              showScaffoldToast(
                context: Get.context!,
                message: result['data']['message']['message'].toString(),
              );
            } else {
              LoginResponseModel _responseModel =
                  LoginResponseModel.fromJson(result['data']);
              String _bearerToken = _responseModel.data?.token ?? '';
              bool _profileUpdated = _responseModel.data?.business != null;

              _box.writeData(storageKeys.bearerToken, _bearerToken);
              _box.writeData(storageKeys.profileUpdated, _profileUpdated);

              await handleSavePassword();

              Get.offAllNamed(_profileUpdated ? '/home' : '/profile-setup');
            }
          }
        },
        loadingWidget: loadingWidget,
      );

  @override
  void onInit() async {
    logoSize.changeSize();
    await retriveSavedPassword();

    super.onInit();
  }
}
