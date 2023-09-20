import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/brand_list_controller.dart';

class AddBrandController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController brandNameController = TextEditingController();

  late RxList<String> brandList;
  late bool isEditMode;
  late String editValue;

  void handleBrandAdding() {
    if (formKey.currentState!.validate()) {
      String trimmedBrandName = brandNameController.text.trim();
      brandList.add(trimmedBrandName);
      brandNameController.clear();
      Get.back();
    }
  }

  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Brand name cannot be empty';
    }

    String trimmedValue = value.trim();
    if (brandList.contains(trimmedValue)) {
      return 'Brand name already exists';
    }
    return null;
  }

  void handleUpdateBrand({required String oldValue, required String newValue}) {
    int index = brandList.indexOf(oldValue);
    if (index != -1) {
      brandList[index] = newValue;
      Get.back();
    }
  }

  @override
  void onInit() {
    super.onInit();
    // brandList = Get.find<BrandListController>().brandList;
    isEditMode = Get.arguments['isEditMode'] ?? false;
    editValue = isEditMode ? Get.arguments['editValue'] : '';
    isEditMode ? brandNameController.text = editValue : null;
  }
}
