import 'package:electronics_pos/app/data/user_info/user_info_model.dart';
import 'package:get/get.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/user_info/user_info_repo.dart';

class MyProfileController extends GetxController {
  //----------Providers------------//
  final apiConfig = AcnooAppApi();
  final userInfoRepo = UserInfoRepoSingleton.instance;
  var userInfo = UserInfo().obs;
  //----------Providers------------//

  RxBool isLoading = false.obs;
  Future<void> getUser() async {
    isLoading(true);
    userInfo.value = await userInfoRepo.fetchUserInfo() ?? UserInfo();
    isLoading(false);
  }

  @override
  void onInit() async {
    await getUser().then((value) => update());

    super.onInit();
  }
}
