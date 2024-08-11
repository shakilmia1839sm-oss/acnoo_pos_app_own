import 'package:get/get.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../services/api_services/api_const.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/user_info/user_info_model.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/constants.dart';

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
    LangKeys.ownerName.tr: null,
    LangKeys.phoneNumber.tr: null,
    LangKeys.email.tr: null,
    // 'Language': null,
    LangKeys.shopAddress.tr: null,
    LangKeys.openingBalance.tr: null,
    LangKeys.nidVerified.tr: null,
    LangKeys.planName.tr: null,
    LangKeys.registered.tr: null,
    LangKeys.dateOfBirth.tr: null,
    LangKeys.expireDate.tr: null,
  };
  void setUserInfo(UserInfo userInfo) {
    userInfoMap['Owner name'] = userInfo.name;
    userInfoMap['Phone Number'] = userInfo.phone;
    userInfoMap['Email'] = userInfo.email;
    userInfoMap['Shop Address'] = userInfo.business?.businessAddress;
    // userInfoMap['Language'] = userInfo.language?.name;
    userInfoMap['Opening Balance'] =
        "${AcnooUtils.businessCurrency}${(userInfo.business?.balance ?? 0).addCommaSeparator}";
    userInfoMap['NID Verified'] = 'N/A';
    userInfoMap['Plan Name'] = userInfo.business?.plan?.name;
    userInfoMap['Registered'] = userInfo.business?.createdAt;
    userInfoMap['Date of Birth'] = userInfo.dob;
    userInfoMap['Expire Date'] = userInfo.business?.subscriptionActive?.endedAt;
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
