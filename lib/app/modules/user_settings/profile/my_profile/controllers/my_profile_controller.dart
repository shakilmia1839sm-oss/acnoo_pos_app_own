import 'package:get/get.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../data/user_info/user_info_model.dart';
import '../../../../../data/user_info/user_info_repo.dart';

class MyProfileController extends GetxController {
  //----------Providers------------//
  final apiConfig = AcnooAppApi();
  final userInfoRepo = UserInfoRepoSingleton.instance;
  var userInfo = UserInfo().obs;
  //----------Providers------------//

  RxBool isLoading = false.obs;
  Future<UserInfo> getUser() async {
    isLoading(true);
    var _tempInfo = await userInfoRepo.fetchUserInfo() ?? UserInfo();
    userInfo.value = _tempInfo;
    isLoading(false);
    update();
    return _tempInfo;
  }

  Map<String, dynamic> userInfoMap = {
    'Shop owner name': null,
    'Phone Number': null,
    'Email': null,
    'Language': null,
    'Opening Balance': null,
    'NID Verified': null,
    'Plan Name': null,
    'Registered Date': null,
    'Date of Birth': null,
    'Expire Date': null,
  };
  void setUserInfo(UserInfo userInfo) {
    userInfoMap['Shop owner name'] = userInfo.name;
    userInfoMap['Phone Number'] = userInfo.phone;
    userInfoMap['Email'] = userInfo.email;
    userInfoMap['Language'] = userInfo.lang;
    userInfoMap['Opening Balance'] = userInfo.business?.balance;
    userInfoMap['NID Verified'] = 'Yes';
    userInfoMap['Plan Name'] = userInfo.business?.plan?.name;
    userInfoMap['Registered Date'] = userInfo.business?.createdAt;
    userInfoMap['Date of Birth'] = userInfo.dob;
    userInfoMap['Expire Date'] = userInfo.business?.plan?.createdAt;
  }

  @override
  void onInit() async {
    await getUser().then((value) {
      setUserInfo(userInfo.value);
      update();
    });

    super.onInit();
  }
}
