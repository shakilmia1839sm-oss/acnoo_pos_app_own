import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../routes/app_pages.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../shared_controller/image_picker_controller.dart';

class MyProfileController extends GetxController {
  final box = GetStorage();
  final imagePickerController = Get.put(AcnooImagePickerController());

  void goToEditView() => Get.toNamed(Routes.EDIT_PROFILE);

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
}
