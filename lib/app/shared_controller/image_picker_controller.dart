import 'dart:io';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../widgets/constants.dart';

class AcnooImagePickerController extends GetxController {
  final GetStorage box = GetStorage();

  Rx<File?> selectedImage = Rx<File?>(null);

  double getSizeInKB({required int bytes, int decimals = 2}) {
    if (bytes <= 0 || decimals <= 0) return 0.0;
    return double.parse((bytes / 1024).toStringAsFixed(decimals));
  }

  Future<File?> cropImage(
      {required File imageFile, int? compressQuality}) async {
    final CroppedFile? tempImage = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
      compressQuality: compressQuality ?? 100,
      uiSettings: [
        AndroidUiSettings(
          toolbarColor: AcnooAppColors.kPrimary,
          toolbarWidgetColor: AcnooAppColors.kWhite,
          lockAspectRatio: false,
        ),
      ],
    );

    if (tempImage != null) {
      return File(tempImage.path);
    }
    return null;
  }

  Future<File?> galleryImage() async {
    //To close the dialog and open gallery
    Get.close(1);
    final imagePicker = ImagePicker();
    final pickedImage =
        await imagePicker.pickImage(source: ImageSource.gallery);
    if (pickedImage != null) {
      //Get the selected image size
      final fileSize = getSizeInKB(bytes: File(pickedImage.path).lengthSync());

      if (!(fileSize < 500.00)) {
        final File? croppedImage = await cropImage(
          imageFile: File(pickedImage.path),
          compressQuality: 50,
        );

        selectedImage(croppedImage);
        return croppedImage;
      }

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
      //Get the selected image size
      final fileSize = getSizeInKB(bytes: File(pickedImage.path).lengthSync());

      if (!(fileSize < 500.00)) {
        final File? croppedImage = await cropImage(
          imageFile: File(pickedImage.path),
          compressQuality: 50,
        );

        selectedImage(croppedImage);
        return croppedImage;
      }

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
