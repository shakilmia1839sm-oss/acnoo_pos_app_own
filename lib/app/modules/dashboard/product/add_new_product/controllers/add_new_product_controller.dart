import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../shared_controller/image_picker_controller.dart';

class AddNewProductController extends GetxController
    with GetTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  //Stock & Pricing Tab Controller
  late TabController tabController;

  //----------Product Image Picker----------//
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

  //Drawer Settings
  Map<String, Map<String, RxBool>> drawerSettings = {
    'Items Section': {
      "Item Category": true.obs,
      "Description": false.obs,
      "Barcode scanning for items": true.obs,
    },
    'Items Stock': {
      "Quantity": true.obs,
      "Free Items Qty": true.obs,
      "Product Units": true.obs,
      "Warehouse": true.obs,
      "Low Stock QTY": true.obs,
      "Expire Date": true.obs,
      "Manufacture ": true.obs,
    },
    'Items Price': {
      "Sale Price": true.obs,
      "Discount Sales Price": true.obs,
      "Purchase Price": true.obs,
      " Dealer Price": true.obs,
      "Wholesale Price": true.obs,
    },
    'Taxes & Discount': {
      "Sale Price Tax": true.obs,
      "Purchase Price Tax": true.obs,
      " Dealer Price Tax": true.obs,
      "Wholesale Price Tax": true.obs,
      "Tax Rate": true.obs,
    },
  };
  List<String> barcodeScannerType = [
    "USB Scanner",
    "Phone camera",
  ];
  RxString selectedBarcodeScannerType = ''.obs;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() => update());
    selectedBarcodeScannerType.value = barcodeScannerType.first;
  }
}
