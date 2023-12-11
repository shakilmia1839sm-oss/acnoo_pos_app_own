import "dart:io";

import "package:electronics_pos/app/widgets/common_widgets.dart";
import "package:flutter/material.dart";
import "package:get/get.dart";

import "../../../../../services/storage_service/local_storage_service.dart";
import "../../../../data/user_info/user_info_repo.dart";
import "../../../../shared_controller/image_picker_controller.dart";
import '../../../../data/auth/business_categories.dart' as businessCategory;

class ProfileSetupController extends GetxController {
  //--------Providers--------//
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();
  final userInfoRepo = UserInfoRepoSingleton.instance;
  //--------Providers--------//

  //--------Get API Data---------//
  RxBool isLoading = false.obs;
  Future<void> getAPIData() async {
    isLoading(true);
    bool complete = await userInfoRepo.getUserInfo();
    complete ? isLoading(false) : isLoading(true);
  }
  //--------Get API Data---------//

  final imagePickerController = Get.put(AcnooImagePickerController());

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

  //------------Form Field Controllers------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController businessNameController = TextEditingController();
  final TextEditingController businessPhoneNumberController =
      TextEditingController();
  final TextEditingController businessAddressController =
      TextEditingController();
  final TextEditingController businessOpeningBalanceController =
      TextEditingController();
  //------------Form Field Controllers------------//

  //Category List
  List<businessCategory.BusinessCategory> categoryList = [];
  int? selectedCategoryId;

  RxString selectedLanguage = RxString("");
  List<String> languages = [
    "Bangla",
    "English",
    "Spanish",
    "French",
    "German",
    "Italian",
    "Chinese",
    "Japanese",
    "Arabic",
    "Russian",
    "Portuguese"
  ];

  String bearer_token = '';
  void handleSubmit({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          print(bearer_token);
          Map<String, dynamic>? _result = await userInfoRepo.editProfile(
            token: bearer_token,
            // fullName: fullNameController.text,
            businessCategoryID: selectedCategoryId!,
            businessName: businessNameController.text,
            // phoneNumber: businessPhoneNumberController.text,
            // companyAddress: businessAddressController.text,
            // lang: selectedLanguage.value,
            openingBalance:
                double.tryParse(businessOpeningBalanceController.text) ?? 0,
            // profileImage: profileImage.value,
          );

          if (_result != null) {
            int _statusCode = _result['statusCode'];
            if (_statusCode != 200) {
              showScaffoldToast(
                context: Get.context!,
                message: _result['message'],
              );
            } else {
              await _box.writeData(storageKeys.profileUpdated, true);
              Get.offAllNamed('/congratulation');
            }
          }
        },
        loadingWidget: loadingWidget,
      );

  @override
  void onInit() async {
    selectedLanguage.value = languages[1];
    print(_box.readData(storageKeys.profileUpdated));

    getAPIData().then((value) async {
      categoryList = userInfoRepo.businessCategory;
      bearer_token = await _box.readData(storageKeys.bearerToken);
      update();
    });
    print(categoryList.length);
    super.onInit();
  }
}
