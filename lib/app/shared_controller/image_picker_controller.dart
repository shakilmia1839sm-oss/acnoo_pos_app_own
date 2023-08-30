import 'dart:io';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';

class AcnooImagePickerController extends GetxController {
  final GetStorage box = GetStorage();

  Rx<File?> selectedImage = Rx<File?>(null);

  Future<File?> galleryImage() async {
    //To close the dialog and open gallery
    Get.close(1);
    final imagePicker = ImagePicker();
    final pickedImage =
        await imagePicker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      selectedImage.value = File(pickedImage.path);
      return File(pickedImage.path);
    }
    return null;
  }

  Future<File?> cameraImage() async {
    //To close the dialog and open gallery
    Get.close(1);
    final imagePicker = ImagePicker();
    final pickedImage = await imagePicker.pickImage(source: ImageSource.camera);
    if (pickedImage != null) {
      selectedImage.value = File(pickedImage.path);
      return File(pickedImage.path);
    }
    return null;
  }

  Future<List<File>?> pickMultipleImages() async {
    Get.close(1);
    final imagePicker = ImagePicker();
    final pickedImages = await imagePicker.pickMultiImage();

    if (pickedImages.isNotEmpty) {
      List<File> selectedFiles =
          pickedImages.map((pickedFile) => File(pickedFile.path)).toList();
      return selectedFiles;
    } else {
      return null;
    }
  }
}
