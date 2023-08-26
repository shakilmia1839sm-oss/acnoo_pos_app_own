import 'dart:io';

import 'package:get/get.dart';

import '../../../../../shared_controller/image_picker_controller.dart';

class AddNewProductController extends GetxController {
  final imagePickerController = Get.put(AcnooImagePickerController());
  RxList<File?> productImages = <File?>[].obs;

  Future<void> addProductImage(bool isCamera) async {
    if (isCamera) {
      final File? image = await imagePickerController.cameraImage();
      if (image != null) {
        productImages.add(image);
      }
    } else {
      final List<File?>? images =
          await imagePickerController.pickMultipleImages();
      if (images != null && images.isNotEmpty) {
        productImages.addAll(images);
      }
    }
    update();
  }
}
