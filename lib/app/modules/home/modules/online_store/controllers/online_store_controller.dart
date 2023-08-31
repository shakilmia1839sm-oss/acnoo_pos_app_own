import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../../shared_controller/image_picker_controller.dart';

class OnlineStoreController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final imagePickerController = Get.put(AcnooImagePickerController());
  final GetStorage box = GetStorage();

  Rx<File?> businessLogo = Rx<File?>(null);
  void handleBusinessLogoUpdate(
      {required bool isCamera, required Rx<File?> fileImage}) async {
    File? image = await (isCamera
        ? imagePickerController.cameraImage()
        : imagePickerController.galleryImage());

    if (image != null) {
      fileImage.value = image;
    }
    update();
  }

  List<String> filterFrequency = [
    'Today',
    'Yesterday',
    'Last Month',
  ];
  RxString selectedFilterFrequency = ''.obs;

  //Drawer Settings
  Map<String, Map<String, RxBool>> drawerSettings = {
    'Store Settings': {
      "Accept Online Orders": true.obs,
      "Delivery Charges": true.obs,
      "Tax": true.obs,
      "Item Discount": false.obs,
      "In Stock": false.obs,
    },
  };

  //For Demo Store
  RxBool hasStore = RxBool(false);

  @override
  void onInit() async {
    super.onInit();
    hasStore.value = await box.read('hasStore') ?? false;
    selectedFilterFrequency.value = filterFrequency.first;
  }
}
