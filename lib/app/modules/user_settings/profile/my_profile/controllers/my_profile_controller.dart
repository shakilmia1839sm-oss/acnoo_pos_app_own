import 'package:get/get.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/user_info/user_info_repo.dart';

class MyProfileController extends GetxController {
  //----------Providers------------//
  final apiConfig = AcnooAppApi();
  final userInfoRepo = UserInfoRepoSingleton.instance;
  //----------Providers------------//

  RxBool isLoading = false.obs;
  Future<void> getUser() async {
    isLoading(true);
    bool complete = await userInfoRepo.getUserInfo();
    complete ? isLoading(false) : isLoading(true);
  }

  @override
  void onInit() async {
    await getUser().then((value) => update());

    super.onInit();
  }
}
