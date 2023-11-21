import 'dart:io';

import 'package:electronics_pos/app/data/user_info/user_info_model.dart';
import 'package:electronics_pos/app/data/user_info/user_info_repo.dart';
import 'package:electronics_pos/services/api_services/api_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../shared_controller/user_profile_controller.dart';
import '../../../../../widgets/common_widgets.dart';

class EditProfileController extends GetxController {
  final imagePickerController = Get.put(AcnooImagePickerController());
  final userProfileController = Get.put(AcnooUserProfileController());

  final GetStorage box = GetStorage();

  UserInfo? userInfo;
  final userInfoRepo = UserInfoRepoSingleton.instance;

  Future<String> getJWT() async => await box.read('jwt') ?? '';

  final apiConf = AcnooAppApi();

  //----------Selected User Data------------//
  int? selectedBusinessCategory;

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

  Future<void> handleSubmit({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;
    if (formKey.currentState!.validate()) {
      if (hasConnection) {
        String token = await getJWT(); // Get the token first

        await Get.showOverlay(
          asyncFunction: () async {
            Map<String, dynamic>? result = await userInfoRepo.editProfile(
              token: token,
              fullName: fullNameController.text,
              businessCategoryID: selectedBusinessCategory!,
              businessName: businessNameController.text,
              phoneNumber: businessPhoneNumberController.text,
              companyAddress: businessAddressController.text,
              lang: selectedLanguage,
              profileImage: profileImage.value,
              openingBalance: double.parse(
                businessOpeningBalanceController.text.isEmpty
                    ? "0"
                    : businessOpeningBalanceController.text,
              ),
            );

            if (result != null) {
              int statusCode = result['statusCode'];
              if (statusCode == 426) {
                await userInfoRepo.updateUserInfo();
                Get.back();
              } else {
                showScaffoldToast(
                  context: Get.context!,
                  message: result['message']['message'],
                );
              }
            }
          },
          loadingWidget: loadingWidget,
        );
      }
    }
  }

  @override
  void onInit() async {
    selectedLanguage = languages.first.toLowerCase();
    userInfo = await Get.arguments['userInfo'];
    super.onInit();
  }

  @override
  void onReady() async {
    if (userInfo != null) {
      await setEditValue(userInfo!).then((value) => update());
    }
    super.onReady();
  }
}
