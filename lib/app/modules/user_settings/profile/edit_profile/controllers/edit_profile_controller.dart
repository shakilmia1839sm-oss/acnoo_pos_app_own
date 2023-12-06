import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../../services/storage_service/local_storage_service.dart';
import '../../../../../data/user_info/user_info_model.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';

class EditProfileController extends GetxController {
  //----------Providers------------//
  final imagePickerController = Get.put(AcnooImagePickerController());
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();
  //----------Providers------------//

  final apiConf = AcnooAppApi();

  //----------Selected User Data------------//
  UserInfo? userInfo;
  int? selectedBusinessCategory;
  String bearerToken = '';
  //----------Selected User Data------------//

  //-------------Text Editing Controllers-------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController businessNameController = TextEditingController();
  final TextEditingController businessPhoneNumberController =
      TextEditingController();
  final TextEditingController businessAddressController =
      TextEditingController();
  final TextEditingController businessOpeningBalanceController =
      TextEditingController();
  //-------------Text Editing Controllers-------------//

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

  String selectedLanguage = '';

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

  void selectImage() {
    Get.dialog(
      AcnooImagePickerPopup(
        galleryImage: () => imagePickerController.galleryImage(),
        cameraImage: () => imagePickerController.cameraImage(),
      ),
      transitionDuration: Duration(milliseconds: 200),
      transitionCurve: Curves.easeInOut,
    );
  }

  Future<void> setEditValue(UserInfo userInfo) async {
    fullNameController.text = userInfo.name ?? '';
    selectedBusinessCategory = userInfo.business?.businessCategoryId;
    businessNameController.text = userInfo.business?.name ?? '';
    businessPhoneNumberController.text = userInfo.phone ?? '';
    businessAddressController.text = userInfo.business?.businessAddress ?? '';
    selectedLanguage = userInfo.lang ?? '';
    businessOpeningBalanceController.text =
        userInfo.business?.balance.toString() ?? '';
  }

  Future<void> handleSubmit({Widget? loadingWidget}) async => Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result = await userInfoRepo.editProfile(
            token: bearerToken,
            fullName: fullNameController.text,
            businessCategoryID: selectedBusinessCategory!,
            businessName: businessNameController.text,
            phoneNumber: businessPhoneNumberController.text,
            companyAddress: businessAddressController.text,
            lang: selectedLanguage,
            openingBalance:
                double.tryParse(businessOpeningBalanceController.text) ?? 0,
            profileImage: profileImage.value,
          );

          if (result != null) {
            int statusCode = result['statusCode'];
            if (statusCode != 200) {
              showScaffoldToast(
                context: Get.context!,
                message: result['message'],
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
    selectedLanguage = languages.first.toLowerCase();
    userInfo = await Get.arguments['userInfo'];
    bearerToken = _box.readData(storageKeys.bearerToken);
    print(bearerToken);
    super.onInit();
  }

  @override
  void onReady() async {
    if (userInfo != null) {
      print('object');
      await setEditValue(userInfo!).then((value) => update());
      print(userInfo?.address);
    }
    super.onReady();
  }
}
