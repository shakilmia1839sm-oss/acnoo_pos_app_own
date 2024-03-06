import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../data/app_info/app_info_repo.dart';
import '../../../../widgets/common_widgets.dart';

class TermsConditionsController extends GetxController {
  final _appInfoRepo = AppInfoRepository.getInstance();
  RxBool isLoading = false.obs;

  String htmlData = 'No Data Found!';

  Future<void> launchURL(String? tutorialURL) async {
    if (tutorialURL != null && tutorialURL.isNotEmpty) {
      Uri uri = Uri.parse(tutorialURL);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'Invalid Link URL',
      );
    }
  }

  @override
  void onInit() async {
    isLoading(true);
    await _appInfoRepo.getTermsConditions().then((value) {
      htmlData = value?.data?.value ?? '';
      isLoading(false);
      update();
    });
    super.onInit();
  }
}
