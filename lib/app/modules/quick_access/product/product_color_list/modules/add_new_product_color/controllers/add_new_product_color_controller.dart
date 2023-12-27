import 'package:electronics_pos/app/data/products/colors/colors_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../../../data/products/colors/colors_repo.dart';
import '../../../../../../../widgets/common_widgets.dart';
import '../../../../add_new_product/controllers/add_new_product_controller.dart';

class AddNewProductColorController extends GetxController {
  final productColorRepo = ProductColorRepoSingleton.instance;
  late RxList<ProductColor> colorList = RxList<ProductColor>();
  bool isEditMode = false;
  ProductColor? editValue = null;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController colorNameController = TextEditingController();
  final TextEditingController hexCodeController = TextEditingController();

  Future<void> addColor({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;
    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          bool result = await productColorRepo.createColor(
              colorName: colorNameController.text,
              hexCode: hexCodeController.text);

          if (result) {
            await productColorRepo.updateColorList();
            var addProductController = Get.find<AddNewProductController>();
            addProductController.update();
            Get.back();
          } else {
            showScaffoldToast(
              context: Get.context!,
              message: 'Something went wrong.',
            );
          }
        },
        loadingWidget: loadingWidget,
      );
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection',
      );
    }
  }

  Future<void> editColor(
      {Widget? loadingWidget,
      required String newColor,
      String? newHexCode}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    //Get the brand id
    int colorID = editValue!.id;

    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          bool result = await productColorRepo.editColor(
              colorID: colorID, newColor: newColor, newHexCode: newHexCode);

          if (result) {
            await productColorRepo.updateColorList();
            Get.back();
          } else {
            showScaffoldToast(
              context: Get.context!,
              message: 'Something went wrong.',
            );
          }
        },
        loadingWidget: loadingWidget,
      );
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection',
      );
    }
  }

  String? handleColorNameValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Color name cannot be empty';
    }

    String trimmedValue = value.trim();
    for (var color in colorList) {
      if (color.name.toLowerCase() == trimmedValue.toLowerCase()) {
        return 'Color name already exists';
      }
    }
    return null;
  }

  @override
  void onInit() async {
    isEditMode = Get.arguments['isEditMode'] ?? false;
    colorList(await productColorRepo.productColor);

    super.onInit();
  }

  @override
  void onReady() {
    editValue = isEditMode ? Get.arguments['editValue'] : null;
    colorNameController.text = isEditMode ? editValue!.name : '';
    hexCodeController.text = isEditMode ? editValue?.hexCode ?? "" : '';

    super.onReady();
  }
}
