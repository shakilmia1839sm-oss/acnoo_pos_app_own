import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../../services/storage_service/local_storage_service.dart';
import '../data/onboard_data.dart';

class OnboardController extends GetxController {
  final onboardItems = AcnooOnboardData.onboardItem;
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();

  late final PageController onboardController = PageController(initialPage: 0);
  RxInt currentPage = 0.obs;

  void handleNext() async {
    if (currentPage.value < onboardItems.length - 1) {
      onboardController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      await _box.writeDataIfNull(storageKeys.onboardComplete, true);
      Get.offAllNamed('/welcome');
    }
  }

  void handleIndicatorTap(int index) {
    onboardController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void handleSkip() async {
    await _box.writeDataIfNull(storageKeys.onboardComplete, true);
    Get.offAllNamed('/welcome');
  }

  void getAnimationValue(ScrollPosition scrollPosition) {}

  @override
  void onInit() {
    onboardController.addListener(
      () => getAnimationValue(onboardController.position),
    );
    super.onInit();
  }
}
