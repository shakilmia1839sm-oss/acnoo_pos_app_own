import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../data/onboard_data.dart';

class OnboardController extends GetxController {
  final onboardItems = AcnooOnboardData.onboardItem;

  final GetStorage box = GetStorage();

  late PageController pageController;
  RxInt currentIndex = 0.obs;

  void nextPage() async {
    if (currentIndex == onboardItems.length - 1) {
      await box.write('onboardComplete', true);
      Get.offAllNamed('/welcome');
    } else {
      pageController.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.ease);
    }
  }

  void handleSkip() async {
    await box.write('onboardComplete', true);
    Get.offAllNamed('/welcome');
  }

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: currentIndex.value);
  }

  @override
  void onClose() {
    super.onClose();
    pageController.dispose();
  }
}
