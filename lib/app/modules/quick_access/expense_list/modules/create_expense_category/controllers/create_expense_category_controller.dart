import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/expense_list_controller.dart';

class CreateExpenseCategoryController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController categoryNameController = TextEditingController();

  late RxList<String> ExpenseCategoryList;
  late bool isEditMode;
  late String editValue;

  void handleCategoryAdding() {
    if (formKey.currentState!.validate()) {
      String trimmedBrandName = categoryNameController.text.trim();
      ExpenseCategoryList.add(trimmedBrandName);
      categoryNameController.clear();
      Get.find<ExpenseListController>().update();
      Get.back();
    }
  }

  void handleUpdateCategory(
      {required String oldValue, required String newValue}) {
    int index = ExpenseCategoryList.indexOf(oldValue);
    if (index != -1) {
      ExpenseCategoryList[index] = newValue;
      Get.find<ExpenseListController>().update();
      Get.back();
    }
  }

  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Category name cannot be empty';
    }

    String trimmedValue = value.trim();
    if (ExpenseCategoryList.contains(trimmedValue)) {
      return 'Category name already exists';
    }
    return null;
  }

  @override
  void onInit() {
    super.onInit();
    ExpenseCategoryList = Get.find<ExpenseListController>().expenseCategory;
    isEditMode = Get.arguments['isEditMode'] ?? false;
    editValue = isEditMode ? Get.arguments['editValue'] : '';
    isEditMode ? categoryNameController.text = editValue : null;
  }
}
