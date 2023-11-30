import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../../services/connectivity_service/connectivity.dart';
import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../../data/auth/user_authentication.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> animation;

  final userAuthProvider = UserAuthenticationProvider();

  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();

  Future<void> _splashRecreate() async {
    // Check if tour complete
    final bool _onboardComplete =
        await _box.readData<bool>('onboardComplete') ?? false;
    if (!_onboardComplete) {
      Get.offAllNamed('/onboard');
    }

    // Check if not logged in
    bool loggedIn = await _isLoggedIn();
    if (!loggedIn) {
      Get.offAllNamed('/welcome');
    } else {
      Get.offAllNamed('/home');
    }
  }

  Future<bool> _isLoggedIn() async {
    String? _token = await _box.readData<String?>(storageKeys.bearerToken);
    if (_token == null) {
      return false;
    }

    return await userAuthProvider.validateToken(_token);
  }

  @override
  void onInit() async {
    super.onInit();
    //Splash Animation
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
    _animationController.forward();

    // _splash();
    await _splashRecreate();

    await Get.put<AcnooConnectivityService>(
      AcnooConnectivityService(),
      permanent: true,
    );
  }

  @override
  void onClose() {
    super.onClose();
    _animationController.dispose();
  }
}
