import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../shared_controller/user_profile_controller.dart';
import '../../../../../widgets/common_widgets.dart';

class EditProfileController extends GetxController {
  final imagePickerController = Get.put(AcnooImagePickerController());
  final userProfileController = Get.put(AcnooUserProfileController());

  //----------User Data------------//
  var userdata;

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

  @override
  void onInit() {
    super.onInit();
    userdata = Get.arguments;
  }
}
