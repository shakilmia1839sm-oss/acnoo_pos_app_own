import 'dart:io';

import '../../add_product_variation/data/product_variation_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../shared_controller/image_picker_controller.dart';

class AddNewProductController extends GetxController
    with GetTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  //TODO:Fix later
  final RxList<ProductVariationModel> productVariationList =
      <ProductVariationModel>[
    ProductVariationModel(
      productName: 'Noodles',
      hasBrand: true,
      hasCapacity: true,
      hasColor: true,
      hasExpireDate: true,
      hasLowStock: true,
      hasModel: true,
      hasSize: true,
      hasType: true,
      hasWarranty: true,
      hasWeight: true,
    ),
  ].obs;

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
      "Brand": true.obs,
      "Barcode scanning for items": true.obs,
    },
    'Items Stock': {
      "Quantity": true.obs,
      "Free Items Qty": true.obs,
      "Product Units": true.obs,
      "Warehouse": true.obs,
      "Low Stock QTY": true.obs,
      "Expire Date": true.obs,
      "Manufacture": true.obs,
    },
    'Items Variation': {
      "Size": true.obs,
      "Color": true.obs,
      "Weight": true.obs,
      "Capacity": false.obs,
      "Type": false.obs,
      "Warranty": false.obs,
      "Model": false.obs,
      "Low Stock": false.obs,
      "Expire Date": false.obs,
    },
    'Items Price': {
      "Sale Price": true.obs,
      "Discount Sales Price": true.obs,
      "Purchase Price": true.obs,
      "Dealer Price": true.obs,
      "Wholesale Price": true.obs,
    },
    'Taxes & Discount': {
      "Sale Price Tax": true.obs,
      "Purchase Price Tax": true.obs,
      "Dealer Price Tax": true.obs,
      "Wholesale Price Tax": true.obs,
      "Tax Rate": true.obs,
    },
  };
  List<String> barcodeScannerType = [
    "USB Scanner",
    "Phone camera",
  ];
  RxString selectedBarcodeScannerType = ''.obs;
  List<String> warrantyDuration = [
    "7 Days",
    "1  Month",
    "3 Month",
    "6 Month",
    "1 Year",
    "3 Years",
    "5 Years",
  ];

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() => update());
    selectedBarcodeScannerType.value = barcodeScannerType.first;
  }
}
