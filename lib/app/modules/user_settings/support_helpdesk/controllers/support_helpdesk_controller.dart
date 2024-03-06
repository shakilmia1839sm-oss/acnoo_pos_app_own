import 'package:get/get.dart';

import '../../../../data/app_info/app_info_repo.dart';
import '../../../../data/app_info/faq_list_model.dart' as faq;

class SupportHelpdeskController extends GetxController {
  final _appInfoRepo = AppInfoRepository.getInstance();

  List<faq.Faq> faqList = [];

  @override
  void onInit() async {
    await _appInfoRepo.getFAQs().then((value) {
      faqList = value?.data?.faq ?? [];
      update();
    });
    super.onInit();
  }
}
