import 'dart:convert';

import 'package:electronics_pos/app/data/user_info/user_info_model.dart';
import 'package:electronics_pos/app/data/user_info/user_info_repo.dart';
import 'package:electronics_pos/services/api_services/api_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../../../../../widgets/common_widgets.dart';
import '../../../../../shared_controller/image_picker_controller.dart';

class MyProfileController extends GetxController {
  final GetStorage box = GetStorage();
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final imagePickerController = Get.put(AcnooImagePickerController());

  void goToEditView() => Get.toNamed('/edit-profile');

  UserInfo? userInfo;

  Future<String> getJWT() async => await box.read('jwt');

  final apiConf = AcnooAppApi();
  Future<void> fetchUserInfo(String token) async {
    try {
      http.Response response = await http.get(
        Uri.parse(apiConf.baseUrl + apiConf.userInfo),
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode == 200) {
        userInfo =
            UserInfo.fromJson(jsonDecode(response.body)['data']['user_info']);

        update();
      }
    } on http.ClientException catch (e) {
      print(e);
    }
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

  @override
  void onInit() async {
    userInfoRepo.fetchUserInfo();
    super.onInit();
  }
}
