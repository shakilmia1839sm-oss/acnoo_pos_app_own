import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class UserSettingsController extends GetxController {
  final GetStorage box = GetStorage();

  RxBool isDarkMode = Get.isDarkMode.obs;

  void handleLogout() async {
    await box.remove('jwt').then((value) => Get.offAllNamed('/welcome'));
  }
}
