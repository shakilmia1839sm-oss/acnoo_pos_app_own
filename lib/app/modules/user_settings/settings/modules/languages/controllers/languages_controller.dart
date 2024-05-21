import 'package:get/get.dart';

class LanguagesController extends GetxController {
  final Map<String, String> supportedLanguage = {
    'English': 'US',
    // 'Spanish': 'ES',
    // 'Hindi': 'IN',
    // 'Arabic': 'SA',
    // 'Italy': 'IT',
    // 'Germany': 'DE',
    // 'France': 'FR',
    // 'Bangladesh': 'BD',
    // 'Canada': 'CA',
    // 'Australia': 'AU',
    // 'Uruguay': 'UY',
    // 'Turkey': 'TR',
  };
  late Rx<MapEntry<String, String>> selectedLanguage;

  @override
  void onInit() {
    super.onInit();
    selectedLanguage = supportedLanguage.entries.first.obs;
  }
}
