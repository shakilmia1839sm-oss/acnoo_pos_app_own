import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class UserSettingsController extends GetxController {
  final GetStorage box = GetStorage();

  RxBool isDarkMode = Get.isDarkMode.obs;

  Future<void> eraseSavedValues() async {
    await box.remove('jwt');
    await box.remove('isProfileCompleted');
  }

  void handleLogout() async => await eraseSavedValues().then(
        (value) {
          Get.offAllNamed('/welcome');
        },
      );
}
