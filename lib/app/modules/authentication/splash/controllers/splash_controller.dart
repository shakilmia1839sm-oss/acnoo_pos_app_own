import 'package:http/http.dart' as http;
import 'package:electronics_pos/services/api_services/api_const.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> animation;

  final GetStorage box = GetStorage();
  final apiConf = AcnooAppApi();

  //Splash Function {can be check if user is logged in or not via conditions}
  void _splash() async {
    final String? jwt = await box.read('jwt') ?? null;
    final bool isProfileCompleted =
        await box.read('isProfileCompleted') ?? false;
    final bool onboardComplete = await box.read('onboardComplete') ?? false;

    Future.delayed(
      Duration(milliseconds: 1800),
      () async {
        int? statusCode;
        if (onboardComplete) {
          if (jwt != null && jwt.isNotEmpty) {
            try {
              var response = await http.get(
                Uri.parse(apiConf.baseUrl + apiConf.userInfo),
                headers: {
                  'Authorization': 'Bearer $jwt',
                },
              );
              statusCode = response.statusCode;
            } on http.ClientException catch (e) {
              print(e);
            } finally {
              if (statusCode == 200) {
                //TODO:Add Checking functionality later
                if (isProfileCompleted) {
                  Get.offAllNamed('/home');
                } else {
                  Get.offAllNamed('/profile-setup');
                }
              } else if (statusCode == 401) {
                Get.offAllNamed('/welcome');
              }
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

  //TODO:Fix this function's condition for final release
  Future<void> _writeInitialValues() async {
    if (box.read('isIDVerified') == null) {
      await box.write('isIDVerified', false);
    }
    if (box.read('isProfileCompleted') == null) {
      await box.write('isProfileCompleted', false);
    }
    if (box.read('hasStore') == null) {
      await box.write('hasStore', false);
    }

    if (box.read('topUpBalance') == null) {
      await box.write('topUpBalance', 0.00);
    }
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
    _splash();

    _writeInitialValues();
  }

  @override
  void onClose() {
    super.onClose();
    _animationController.dispose();
  }
}
