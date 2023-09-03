import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> animation;

  final GetStorage box = GetStorage();

  //Splash Function {can be check if user is logged in or not via conditions}
  void _splash() async {
    final onboardComplete = await box.read('onboardComplete') ?? false;
    Future.delayed(const Duration(milliseconds: 1800), () {
      onboardComplete
          // TODO: change this to welcome screen while building final apk
          ? Get.offAllNamed('/home')
          : Get.offAllNamed('/onboard');
    });
  }

//TODO: Change Routes.Home to Routes.Routes.LOGIN_REGISTRATION before release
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
    _splash();

    await box.write('hasStore', false);
    await box.write('isVerified', false);
  }

  @override
  void onClose() {
    super.onClose();
    _animationController.dispose();
  }
}
