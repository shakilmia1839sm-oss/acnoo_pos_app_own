import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/employee_management_controller.dart';

class AddDesignationController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController designationNameController =
      TextEditingController();

  late RxList<String> designationList;
  late bool isEditMode;
  late String editValue;

  void handleDesignationAdding() {
    if (formKey.currentState!.validate()) {
      String trimmedBrandName = designationNameController.text.trim();
      designationList.add(trimmedBrandName);
      designationNameController.clear();
      Get.find<EmployeeManagementController>().update();
      Get.back();
    }
  }

  void handleUpdateDesignation(
      {required String oldValue, required String newValue}) {
    int index = designationList.indexOf(oldValue);
    if (index != -1) {
      designationList[index] = newValue;
      Get.find<EmployeeManagementController>().update();
      Get.back();
    }
  }

  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Designation name cannot be empty';
    }

    String trimmedValue = value.trim();
    if (designationList.contains(trimmedValue)) {
      return 'Designation name already exists';
    }
    return null;
  }

  @override
  void onInit() {
    super.onInit();
    designationList = Get.find<EmployeeManagementController>().designationList;
    isEditMode = Get.arguments['isEditMode'] ?? false;
    editValue = isEditMode ? Get.arguments['editValue'] : '';
    isEditMode ? designationNameController.text = editValue : null;
  }
}
