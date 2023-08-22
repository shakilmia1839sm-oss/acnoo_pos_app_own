import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../shared_controller/image_picker_controller.dart';
import '../../../../shared_controller/user_profile_controller.dart';
import '../../../../widgets/common_widgets.dart';

class ProfileSetupController extends GetxController {
  final GetStorage box = GetStorage();
  final imagePickerController = Get.put(AcnooImagePickerController());
  final userProfileController = Get.put(AcnooUserProfileController());

  //TextEditingControllers
  late TextEditingController businessCategoryController;
  late TextEditingController businessNameController;
  late TextEditingController businessPhoneNoController;
  late TextEditingController businessAddressController;
  late TextEditingController selectedLanguageController;

  RxBool setupComplete = true.obs;
  AcnooUserModel? user;

  void saveUser() {
    user = AcnooUserModel(
      businessCategory: 'businessCategory',
      businessName: businessAddressController.text,
      businessPhoneNo: businessPhoneNoController.text,
      businessAddress: businessAddressController.text,
      selectedLanguage: 'selectedLanguage',
    );
  }

  void selectImage() {
    Get.dialog(AcnooImagePickerPopup(),
        transitionDuration: Duration(milliseconds: 200),
        transitionCurve: Curves.easeInOut);
  }

  void onComplete() {
    Get.offAllNamed('/congratulation');
  }

  //
  @override
  void onInit() {
    super.onInit();
    businessCategoryController = TextEditingController();
    businessNameController = TextEditingController();
    businessPhoneNoController = TextEditingController();
    businessAddressController = TextEditingController();
    selectedLanguageController = TextEditingController();
  }
}

// User Model
class AcnooUserModel {
  String businessCategory;
  String businessName;
  String businessPhoneNo;
  String businessAddress;
  String selectedLanguage;

  AcnooUserModel({
    required this.businessCategory,
    required this.businessName,
    required this.businessPhoneNo,
    required this.businessAddress,
    required this.selectedLanguage,
  });
}
