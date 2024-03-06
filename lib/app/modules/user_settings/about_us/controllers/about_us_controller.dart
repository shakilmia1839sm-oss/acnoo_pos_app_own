import 'package:get/get.dart';

import '../../../../data/app_info/app_info_repo.dart';

class AboutUsController extends GetxController {
  final _appInfoRepo = AppInfoRepository.getInstance();
  RxBool isLoading = false.obs;

  String htmlData = 'No Data Found!';

  @override
  void onInit() async {
    isLoading(true);
    await _appInfoRepo.getAboutUs().then((value) {
      htmlData = value ?? '';
      isLoading(false);
      update();
    });
    super.onInit();
  }
}
