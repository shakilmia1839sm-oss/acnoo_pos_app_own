import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:get/get.dart';

class AcnooOnboardData {
  static final List<AcnooOnboardItem> onboardItem = [
    AcnooOnboardItem(
      image: 'assets/images/onboard_images/onboard_new_01.png',
      title: LangKeys.onboardTitle1.tr,
      subtitle:
          LangKeys.onboardSubTitle1.tr,
    ),
    AcnooOnboardItem(
      image: 'assets/images/onboard_images/onboard_new_02.png',
      title: LangKeys.onboardTitle2.tr,
      subtitle:
          LangKeys.onboardSubtitle2.tr,
    ),
    AcnooOnboardItem(
      image: 'assets/images/onboard_images/onboard_new_03.png',
      title: LangKeys.onboardTitle3.tr,
      subtitle:
          LangKeys.onboardSubtitle3.tr,
    )
  ];
}

class AcnooOnboardItem {
  String image;
  String title;
  String subtitle;

  AcnooOnboardItem({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}
