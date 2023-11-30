import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../../services/connectivity_service/connectivity.dart';
import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../../data/auth/user_authentication_provider.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> animation;

  final userAuthProvider = UserAuthenticationProvider();
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();

  Future<void> _splashRecreate() async {
    final bool _onboardComplete =
        await _box.readData<bool>(storageKeys.onboardComplete) ?? false;
    final bool loggedIn = await _isLoggedIn();

    Get.offAllNamed(
      _onboardComplete ? (loggedIn ? '/home' : '/welcome') : '/onboard',
    );
  }

  Future<bool> _isLoggedIn() async {
    final String? _token =
        await _box.readData<String?>(storageKeys.bearerToken);
    return _token != null && await userAuthProvider.validateToken(_token);
  }

  @override
  void onInit() async {
    super.onInit();

    // Splash Animation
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

    // Execute splash logic
    Future.delayed(
      Duration(milliseconds: 1500),
      () async => await _splashRecreate(),
    );

    // Register AcnooConnectivityService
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
