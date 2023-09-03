import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../controllers/category_list_controller.dart';
import '../../../data/category_model.dart';

class AddCategoryController extends GetxController {
  late RxList<AcnooCategoryModel> categoryList;
  final TextEditingController categoryNameController = TextEditingController();

  late AcnooCategoryModel? editCategoryValue;
  late bool isEditMode;

  late Map<String, RxBool?> variationValues;

  void handleAddingNewCategory() {
    AcnooCategoryModel tempCategory = AcnooCategoryModel(
      categoryName: categoryNameController.text,
      hasSize: variationValues["Size"]!.value,
      hasColor: variationValues["Color"]!.value,
      hasWeight: variationValues["Weight"]!.value,
      hasCapacity: variationValues["Capacity"]!.value,
      hasType: variationValues["Type"]!.value,
      hasWarranty: variationValues["Warranty"]!.value,
      hasModel: variationValues["Model"]!.value,
      hasLowStock: variationValues["LowStock"]!.value,
      hasExpireDate: variationValues["ExpireDate"]!.value,
    );

    categoryList.add(tempCategory);

    Get.find<CategoryListController>().update();
  }

  void handleUpdate({required AcnooCategoryModel oldValue}) {
    int index = categoryList.indexWhere((category) => category == oldValue);
    AcnooCategoryModel newValue = AcnooCategoryModel(
      categoryName: categoryNameController.text,
      hasSize: variationValues["Size"]!.value,
      hasColor: variationValues["Color"]!.value,
      hasWeight: variationValues["Weight"]!.value,
      hasCapacity: variationValues["Capacity"]!.value,
      hasType: variationValues["Type"]!.value,
      hasWarranty: variationValues["Warranty"]!.value,
      hasModel: variationValues["Model"]!.value,
      hasBrand: variationValues["Brand"]!.value,
      hasLowStock: variationValues["Low Stock"]!.value,
      hasExpireDate: variationValues["Expire Date"]!.value,
    );

    if (index != -1) {
      categoryList[index] = newValue;
      Get.find<CategoryListController>().update();
    }
  }

  @override
  void onInit() {
    super.onInit();

    isEditMode = Get.arguments['isEditMode'] ?? false;
    editCategoryValue = isEditMode ? Get.arguments['editCategoryValue'] : null;

    variationValues = {
      "Size": editCategoryValue?.hasSize.obs ?? false.obs,
      "Color": editCategoryValue?.hasColor.obs ?? false.obs,
      "Weight": editCategoryValue?.hasWeight.obs ?? false.obs,
      "Capacity": editCategoryValue?.hasCapacity.obs ?? false.obs,
      "Type": editCategoryValue?.hasType.obs ?? false.obs,
      "Warranty": editCategoryValue?.hasWarranty.obs ?? false.obs,
      "Model": editCategoryValue?.hasModel.obs ?? false.obs,
      "Brand": editCategoryValue?.hasModel.obs ?? false.obs,
      "Low Stock": editCategoryValue?.hasLowStock.obs ?? false.obs,
      "Expire Date": editCategoryValue?.hasExpireDate.obs ?? false.obs,
    };
    categoryNameController.text =
        isEditMode ? (editCategoryValue?.categoryName ?? '') : '';

    categoryList = Get.find<CategoryListController>().categoryList;
  }
}
