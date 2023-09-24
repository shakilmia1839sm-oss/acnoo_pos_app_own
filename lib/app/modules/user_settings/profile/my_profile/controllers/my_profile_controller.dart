import 'package:electronics_pos/services/api_services/api_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';

class MyProfileController extends GetxController {
  final GetStorage box = GetStorage();
  final apiConfig = AcnooAppApi();
  final userInfoRepo = UserInfoRepoSingleton.instance;

  final imagePickerController = Get.put(AcnooImagePickerController());

  void goToEditView() => Get.toNamed('/edit-profile');

  RxBool isLoading = false.obs;
  Future<void> getUser() async {
    isLoading(true);
    bool complete = await userInfoRepo.getUserInfo();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<String> getJWT() async => await box.read('jwt');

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
    await getUser().then((value) => update());
    String jwt = await getJWT();

    print(jwt);
    super.onInit();
  }
}
