import 'package:get/get.dart';

import '../../../../../../../services/language/supported_languages.dart';

class LanguagesController extends GetxController {
  final languageService = Get.find<AcnooLanguageService>();

  Rx<AcnooLanguageModel?> selectedLanguage = Rx<AcnooLanguageModel?>(null);
  void handleChangingLanguage(AcnooLanguageModel? language) {
    if (language == null) return;
    Get.updateLocale(language.locale);
    selectedLanguage(language);
  }

  @override
  void onInit() {
    selectedLanguage.value = languageService.savedLanguage;
    super.onInit();
  }
}
