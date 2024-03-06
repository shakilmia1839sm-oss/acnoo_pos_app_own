import 'package:get/get.dart';

import '../../../../data/app_info/app_info_repo.dart';
import '../../../../data/app_info/faq_list_model.dart' as faq;
import '../../../../data/app_info/tutorial_list_model.dart' as tlm;

class SupportHelpdeskController extends GetxController {
  final appInfoRepo = AppInfoRepository.getInstance();

  RxBool isLoading = false.obs;
  List<faq.Faq> faqList = [];
  List<tlm.Datum> tutorialList = [];

  Future<void> _getAPIData() async {
    isLoading(true);
    faqList = (await appInfoRepo.getFAQs())?.data?.faq ?? [];
    tutorialList = (await appInfoRepo.getTutorials())?.data ?? [];
    update();
  }

  @override
  void onInit() async {
    await _getAPIData().then((value) => isLoading(false));
    super.onInit();
  }
}
