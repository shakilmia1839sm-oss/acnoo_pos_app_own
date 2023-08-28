import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/unit_list_controller.dart';

class AddUnitController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController unitNameController = TextEditingController();

  late RxList<String> brandList;
  late bool isEditMode;
  late String editValue;

  void handleUnitAdding() {
    if (formKey.currentState!.validate()) {
      String trimmedBrandName = unitNameController.text.trim();
      brandList.add(trimmedBrandName);
      unitNameController.clear();
      Get.back();
    }
  }

  void handleUpdateUnit({required String oldValue, required String newValue}) {
    int index = brandList.indexOf(oldValue);
    if (index != -1) {
      brandList[index] = newValue;
      Get.back();
    }
  }

  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Unit name cannot be empty';
    }

    String trimmedValue = value.trim();
    if (brandList.contains(trimmedValue)) {
      return 'Unit name already exists';
    }
    return null;
  }

  @override
  void onInit() {
    super.onInit();
    brandList = Get.find<UnitListController>().unitList;
    isEditMode = Get.arguments['isEditMode'] ?? false;
    editValue = isEditMode ? Get.arguments['editValue'] : '';
    isEditMode ? unitNameController.text = editValue : null;
  }
}
