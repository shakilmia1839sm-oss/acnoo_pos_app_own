import 'dart:io';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../shared_controller/image_picker_controller.dart';
import '../../../home/modules/online_store/controllers/online_store_controller.dart';

class AddNewStoreController extends GetxController {
  final GetStorage box = GetStorage();

  final imagePickerController = Get.put(AcnooImagePickerController());
  Rx<File?> businessLogo = Rx<File?>(null);
  Rx<File?> banner = Rx<File?>(null);

  void handleImagePicker(
      {required bool isCamera, required Rx<File?> fileImage}) async {
    File? image = await (isCamera
        ? imagePickerController.cameraImage()
        : imagePickerController.galleryImage());

    if (image != null) {
      fileImage.value = image;
    }
    update();
  }

  void handleSave() async {
    await box.write('hasStore', true);
    Get.find<OnlineStoreController>().onInit();
    Get.back();
  }
}
