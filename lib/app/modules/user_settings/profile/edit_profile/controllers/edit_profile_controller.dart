import 'dart:io';

import 'package:electronics_pos/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../../services/storage_service/local_storage_service.dart';
import '../../../../../data/auth/user_authentication_provider.dart';
import '../../../../../data/user_info/locale/locale_repo.dart';
import '../../../../../data/user_info/user_info_model.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';

class EditProfileController extends GetxController {
  final apiConf = AcnooAppApi();

  //----------Providers------------//
  final imagePickerController = Get.put(AcnooImagePickerController());
  final userAuthProvider = UserAuthenticationProvider();
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final localeRepo = LocaleRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> _fetchRepoData() async {
    isLoading(true);
    await localeRepo.getLocale();
    isLoading(false);
    update();
  }
  //----------Providers------------//

  //----------Selected User Data------------//
  UserInfo? userInfo;
  //----------Selected User Data------------//

  //-------------Form Field Props-------------//
  late final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController fullNameController = TextEditingController();
  late final TextEditingController businessNameController =
      TextEditingController();
  late final TextEditingController businessPhoneNumberController =
      TextEditingController();
  late final TextEditingController businessEmailController =
      TextEditingController();
  late final TextEditingController businessAddressController =
      TextEditingController();
  late final TextEditingController businessOpeningBalanceController =
      TextEditingController();
  late final TextEditingController dateOfBirthController =
      TextEditingController();

  int? selectedBusinessCategory;
  String? selectedLanguage;
  String? countryCode;

  //-------------Form Field Props-------------//

  Rx<File?> profileImage = Rx<File?>(null);
  Future<void> pickProfileImage(bool isCamera) async {
    final File? image = isCamera
        ? await imagePickerController.cameraImage()
        : await imagePickerController.galleryImage();

    if (image != null) {
      profileImage.value = image;
    }
    update();
  }

  Future<void> setEditValue() async {
    var _data = Get.arguments?["userInfo"];
    if (_data == null && _data is! UserInfo) return;

    userInfo = _data;

    fullNameController.text = userInfo?.name ?? '';
    selectedBusinessCategory = userInfo?.business?.businessCategoryId;
    businessNameController.text = userInfo?.business?.name ?? '';
    businessPhoneNumberController.text = userInfo?.phone ?? '';
    businessEmailController.text = userInfo?.email ?? '';
    businessAddressController.text = userInfo?.business?.businessAddress ?? '';
    selectedLanguage = userInfo?.language?.alias;
    if (userInfo?.dob != null) {
      dateOfBirthController.text =
          DateFormat('dd/MM/yyyy').format(userInfo!.dob!);
    }
    countryCode = userInfo?.business?.countryCode;
    businessOpeningBalanceController.text =
        (userInfo?.business?.balance ?? 0).addCommaSeparator;
  }

  void handleSubmit({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result = await userAuthProvider.editProfile(
            token: _box.readData(storageKeys.bearerToken),
            name: fullNameController.text,
            businessCategoryID: selectedBusinessCategory!,
            businessName: businessNameController.text,
            image: profileImage.value,
            phoneNumber: businessPhoneNumberController.text,
            email: businessEmailController.text,
            openingBalance:
                num.tryParse(businessOpeningBalanceController.text) ?? 0,
            language: selectedLanguage,
            countryCode: countryCode,
            businessAddress: businessAddressController.text,
            dateOfBirth: dateOfBirthController.text,
          );

          if (result != null) {
            int statusCode = result['statusCode'];
            if (statusCode != 200) {
              showScaffoldToast(
                context: Get.context!,
                message: result['data']?['message']?.toString() ??
                    'Unknown error occured',
              );
            } else {
              await userInfoRepo.updateUserInfo();
              Get.back(closeOverlays: true);
            }
          }
        },
        loadingWidget: loadingWidget,
      );

  @override
  void onInit() async {
    await _fetchRepoData()
        .then((value) => setEditValue())
        .then((value) => update());
    super.onInit();
  }
}
