import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../../data/auth/login_response_model.dart';
import '../../../../data/business/business_settings/business_settings_repo.dart';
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
  Future<void> loginSubmit({Widget? loadingWidget}) async {
    final _result = await Get.showOverlay(
      asyncFunction: () async => await userAuthProvider.userLogin(
        email: emailController.text,
        password: passwordController.text,
      ),
      loadingWidget: loadingWidget,
    );

    if (_result != null) {
      final int _statusCode = _result['statusCode'];

      if (_statusCode != 200) {
        final String _message =
            _result['data']?['message']?['message']?.toString() ??
                'Something went wrong, please try again!';
        return showScaffoldToast(context: Get.context!, message: _message);
      } else {
        final _responseModel = LoginResponseModel.fromJson(_result['data']);
        final _bearerToken = _responseModel.data?.token ?? '';
        final _profileUpdated = _responseModel.data?.business != null;

        _box.writeData(storageKeys.bearerToken, _bearerToken);
        _box.writeData(storageKeys.profileUpdated, _profileUpdated);
        await _handleSavePassword();

        if (!Get.isRegistered<BusinessSettingsRepository>()) {
          final _businessSettings = await Get.putAsync(
            () => BusinessSettingsRepository().init(),
          );
          _businessSettings.token = _bearerToken;

          await _businessSettings.getBusinessSettings(reloadSettings: true);
          Get.offAllNamed(_profileUpdated ? '/home' : '/profile-setup');
        } else {
          Get.offAllNamed(_profileUpdated ? '/home' : '/profile-setup');
        }
      }
    }
  }
  //-------------Login Function--------------//

  @override
  void onInit() async {
    await _retrieveSavedPassword();
    super.onInit();
  }
}
