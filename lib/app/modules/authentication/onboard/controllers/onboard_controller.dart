import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../../services/storage_service/local_storage_service.dart';
import '../data/onboard_data.dart';

class OnboardController extends GetxController {
  final onboardItems = AcnooOnboardData.onboardItem;
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();

  late final PageController imageController = PageController(initialPage: 0);
  late final PageController textController = PageController(initialPage: 0);
  RxInt currentPage = 0.obs;

  void handleNext() async {
    if (currentPage.value < onboardItems.length - 1) {
      imageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      textController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      await _box.writeDataIfNull(storageKeys.onboardComplete, true);
      Get.offAllNamed('/welcome');
    }
  }

  void handleSkip() async {
    await _box.writeDataIfNull(storageKeys.onboardComplete, true);
    Get.offAllNamed('/welcome');
  }
}
