import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../../services/api_services/api_const.dart';
import '../../../../data/user_info/user_info_repo.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> animation;

  final GetStorage box = GetStorage();
  final apiConf = AcnooAppApi();
  final userInfoRepo = UserInfoRepoSingleton.instance;

  Future<bool> checkJWT(String jwt) async {
    bool isValidJWT = false;

    try {
      http.Response response = await http.get(
        Uri.parse(apiConf.baseUrl + apiConf.userInfo),
        headers: {
          'Authorization': 'Bearer $jwt',
        },
      );
      if (response.statusCode == 200) {
        isValidJWT = true;
        return isValidJWT;
      } else {
        isValidJWT = false;
        return isValidJWT;
      }
    } on http.ClientException catch (e) {
      print(e);
    }

    return isValidJWT;
  }

  Future<void> _splashRecreate() async {
    //Check if tour complete
    final bool onboardComplete = await box.read('onboardComplete') ?? false;

    //Check if logged in
    String? jwt = await box.read('jwt') ?? null;

    Future.delayed(
      Duration(milliseconds: 1800),
      () async {
        if (onboardComplete) {
          if (jwt != null) {
            bool isProfileComplete =
                await box.read('isProfileCompleted') ?? false;
            if (isProfileComplete) {
              Get.offAllNamed('/home');
            } else {
              Get.offAllNamed('/profile-setup');
            }
          } else {
            Get.offAllNamed('/welcome');
          }
        } else {
          Get.offAllNamed('/onboard');
        }
      },
    );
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
  }

  @override
  void onClose() {
    super.onClose();
    _animationController.dispose();
  }
}
