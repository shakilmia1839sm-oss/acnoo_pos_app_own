import 'dart:io';

import 'package:electronics_pos/app/shared_controller/image_picker_controller.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class IdVerificationController extends GetxController {
  final imagePickerController =
      Get.put<AcnooImagePickerController>(AcnooImagePickerController());

  final GetStorage box = GetStorage();

  Rx<File?> frontSide = Rx<File?>(null);
  Rx<File?> backSide = Rx<File?>(null);

  void pickNidImage({required bool isFront, required bool isCamera}) async {
    File? tmpImage;
    try {
      tmpImage = isCamera
          ? await imagePickerController.cameraImage()
          : await imagePickerController.galleryImage();
    } catch (e) {
      print(e);
    } finally {
      if (isFront) {
        frontSide.value = tmpImage;
      } else {
        backSide.value = tmpImage;
      }
      update();
    }
  }

  Future<void> saveIDSettings() async {
    if (frontSide.value != null && backSide.value != null) {
      await box.write('isIDVerified', true);
      await box.write('idFront', frontSide.value);
      await box.write('idBack', backSide.value);
    }
  }
}
