import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../data/onboard_data.dart';

class OnboardController extends GetxController {
  final onboardItems = AcnooOnboardData.onboardItem;

  final box = GetStorage();

  late PageController pageController;
  RxInt currentIndex = 0.obs;

  void nextPage() {
    if (currentIndex == onboardItems.length - 1) {
      box.write('onboardComplete', true);
      Get.offAllNamed('/welcome');
    } else {
      pageController.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.ease);
    }
  }

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: 0);
  }

  @override
  void onClose() {
    super.onClose();
    pageController.dispose();
  }
}
