import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../../services/connectivity_service/connectivity.dart';
import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../../data/auth/user_authentication_provider.dart';
import '../../../../data/business/business_settings/business_settings_repo.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> animation;

  final userAuthProvider = UserAuthenticationProvider();
  final _box = Get.find<AcnooLocalStorageService>();
  final _businessSettings = Get.find<BusinessSettingsRepository>();

  final storageKeys = AcnooLocalStorageKeys();

  //---------Splash Animation----------//
  Future<void> _initAnimation() async {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    animation = Tween<double>(begin: 1.10, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
    await _animationController.forward();
  }

  //---------Splash Animation----------//

  //---------Execute Splash Logic----------//
  Future<void> _executeSplashLogic() async {
    await Future.delayed(
      Duration(milliseconds: 1500),
      () async => await _splashRecreate(),
    );
  }

  //---------Execute Splash Logic----------//

  //---------Global Connectivity Service----------//
  Future<void> _registerConnectivityService() async {
    await Get.put<AcnooConnectivityService>(
      AcnooConnectivityService(),
      permanent: true,
    );
  }

  //---------Global Connectivity Service----------//

  //---------Splash Logic----------//
  Future<void> _splashRecreate() async {
    final bool _onboardComplete =
        _box.readData<bool>(storageKeys.onboardComplete) ?? false;
    final bool _profileUpdated =
        _box.readData<bool>(storageKeys.profileUpdated) ?? false;

    final _apiResult = await _isLoggedIn();
    final bool _loggedIn = _apiResult['loggedIn'] ?? false;
    final bool _profileSetup = _apiResult['profileSetup'] ?? false;

    String route;
    Map<String, dynamic>? arguments;

    if (_onboardComplete) {
      if (_loggedIn) {
        _businessSettings.token = _box.readData(storageKeys.bearerToken);
        if (_profileSetup || _profileUpdated) {
          await _businessSettings.getBusinessSettings(reloadSettings: true);
          route = '/home';
        } else {
          route = '/profile-setup';
          // passing previousRoute to handle leadingWidget & leadingWidth on ProfileSetupNewView
          arguments = {'previousRoute': '/splash'};
        }
      } else {
        route = '/welcome';
      }
    } else {
      route = '/onboard';
    }

    Get.offAllNamed(route, arguments: arguments);
  }

  //---------Splash Logic----------//

  //---------Check Login with Valid Token----------//
  Future<Map<String, bool>> _isLoggedIn() async {
    final String? _token =
        await _box.readData<String?>(storageKeys.bearerToken);

    final _result = await userAuthProvider.validateToken(_token);

    return {
      "loggedIn": _result != null,
      "profileSetup": _result?.business != null,
    };
  }

  //---------Check Login with Valid Token----------//

  @override
  void onInit() async {
    await _initAnimation();
    await _executeSplashLogic();
    //await _registerConnectivityService();
    super.onInit();
  }

  @override
  void onClose() {
    _animationController.dispose();
    super.onClose();
  }
}
