import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../../services/storage_service/local_storage_service.dart';
import '../data/onboard_data.dart';

class OnboardController extends GetxController {
  final onboardItems = AcnooOnboardData.onboardItem;
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();

  final int onboardItemsLength = AcnooOnboardData.onboardItem.length;

  late final PageController pageController =
      PageController(initialPage: currentIndex.value);
  late final RxInt currentIndex = 0.obs;

  void nextPage() async {
    if (currentIndex == onboardItemsLength - 1) {
      await _box.writeDataIfNull(storageKeys.onboardComplete, true);
      Get.offAllNamed('/welcome');
    } else {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  void handleSkip() async {
    await _box.writeDataIfNull(storageKeys.onboardComplete, true);
    Get.offAllNamed('/welcome');
  }

  @override
  void onClose() {
    super.onClose();
    pageController.dispose();
  }
}
