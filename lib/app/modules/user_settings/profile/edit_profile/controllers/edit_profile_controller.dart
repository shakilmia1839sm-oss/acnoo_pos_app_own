import 'package:electronics_pos/services/api_services/api_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../shared_controller/user_profile_controller.dart';
import '../../../../../widgets/common_widgets.dart';

class EditProfileController extends GetxController {
  final imagePickerController = Get.put(AcnooImagePickerController());
  final userProfileController = Get.put(AcnooUserProfileController());

  final GetStorage box = GetStorage();

  Future<String> getJWT() async => await box.read('jwt') ?? '';

  final apiConf = AcnooAppApi();

  Future<void> retrieveUserInfo(String token) async {
    try {
      http.Response response = await http.get(
        Uri.parse(apiConf.baseUrl + apiConf.userInfo),
        headers: {"Authorization": "Bearer $token"},
      );

      print(response.body);
    } on http.ClientException catch (e) {
      print(e);
    }
  }

  //----------User Data------------//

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
  void onInit() async {
    getJWT().then((value) async => await retrieveUserInfo(value));

    super.onInit();
  }
}
