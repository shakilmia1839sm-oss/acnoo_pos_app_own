import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/income_list_controller.dart';

class CreateIncomeCategoryController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController categoryNameController = TextEditingController();

  late RxList<String> incomeCategoryList;
  late bool isEditMode;
  late String editValue;

  void handleCategoryAdding() {
    if (formKey.currentState!.validate()) {
      String trimmedBrandName = categoryNameController.text.trim();
      incomeCategoryList.add(trimmedBrandName);
      categoryNameController.clear();
      Get.find<IncomeListController>().update();
      Get.back();
    }
  }

  void handleUpdateCategory(
      {required String oldValue, required String newValue}) {
    int index = incomeCategoryList.indexOf(oldValue);
    if (index != -1) {
      incomeCategoryList[index] = newValue;
      Get.find<IncomeListController>().update();
      Get.back();
    }
  }

  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Unit name cannot be empty';
    }

    String trimmedValue = value.trim();
    if (incomeCategoryList.contains(trimmedValue)) {
      return 'Unit name already exists';
    }
    return null;
  }

  @override
  void onInit() {
    super.onInit();
    incomeCategoryList = Get.find<IncomeListController>().incomeCategory;
    isEditMode = Get.arguments['isEditMode'] ?? false;
    editValue = isEditMode ? Get.arguments['editValue'] : '';
    isEditMode ? categoryNameController.text = editValue : null;
  }
}
