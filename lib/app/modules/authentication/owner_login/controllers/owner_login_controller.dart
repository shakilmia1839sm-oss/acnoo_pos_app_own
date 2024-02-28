import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../../data/auth/login_response_model.dart';
import '../../../../data/auth/user_authentication_provider.dart';
import '../../../../shared_controller/form_validation_controller.dart';
import '../../../../widgets/common_widgets.dart';

class OwnerLoginController extends GetxController {
  //--------Providers--------//
  final userAuthProvider = UserAuthenticationProvider();
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();
  //--------Providers--------//

  //-------------Form Field Props--------------//
  final formController = Get.put<AcnooFormController>(AcnooFormController());
  final GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  RxBool savePassword = RxBool(false);
  //-------------Form Field Props--------------//

  //-------------Save / Retrive Password Func--------------//
  Future<void> _handleSavePassword() async {
    if (savePassword.value) {
      await _box.writeData(storageKeys.savedEmail, emailController.text);
      await _box.writeData(storageKeys.savedPassword, passwordController.text);
    }
    return;
  }

  Future<void> _retrieveSavedPassword() async {
    String savedEmail =
        await _box.readData<String>(storageKeys.savedEmail) ?? '';
    String savedPassword =
        await _box.readData<String>(storageKeys.savedPassword) ?? '';

    bool hasSavedCredentials =
        savedEmail.isNotEmpty || savedPassword.isNotEmpty;

    if (hasSavedCredentials) {
      savePassword(true);
      emailController.text = savedEmail;
      passwordController.text = savedPassword;
    }
  }
  //-------------Save / Retrive Password Func--------------//

  //-------------Login Function--------------//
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
                message: result['data']?['message']?['message']?.toString() ??
                    'Something went wrong, please try again!',
              );
            } else {
              LoginResponseModel _responseModel =
                  LoginResponseModel.fromJson(result['data']);
              String _bearerToken = _responseModel.data?.token ?? '';
              bool _profileUpdated = _responseModel.data?.business != null;

              _box.writeData(storageKeys.bearerToken, _bearerToken);
              _box.writeData(storageKeys.profileUpdated, _profileUpdated);

              await _handleSavePassword();

              Get.offAllNamed(_profileUpdated ? '/home' : '/profile-setup');
            }
          }
        },
        loadingWidget: loadingWidget,
      );
  //-------------Login Function--------------//

  @override
  void onInit() async {
    await _retrieveSavedPassword();
    super.onInit();
  }
}
