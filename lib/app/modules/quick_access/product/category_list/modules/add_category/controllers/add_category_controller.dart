import 'package:electronics_pos/app/data/products/category/categories_model.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../../../data/products/category/categories_repo.dart';
import '../../../../../../../widgets/common_widgets.dart';

class AddCategoryController extends GetxController {
  final categoryRepo = ProductCategoriesRepoSingleton.instance;
  late RxList<ProductCategory> categoryList = RxList<ProductCategory>();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController categoryNameController = TextEditingController();

  ProductCategory? editCategoryValue;
  late bool isEditMode;

  Future<void> addCategory({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;
    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          bool result = await categoryRepo.createCategory(
              categoryName: categoryNameController.text);

          if (result) {
            await categoryRepo.updateCategoryList();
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

  Future<void> editCategory(
      {Widget? loadingWidget, required String newValue}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    //Get the category id
    int categoryID = editCategoryValue!.id;

    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          bool result = await categoryRepo.editCategory(
              categoryID: categoryID, newValue: newValue);

          if (result) {
            await categoryRepo.updateCategoryList();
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

  // late Map<String, RxBool?> variationValues;

  // void handleAddingNewCategory() {
  //   AcnooCategoryModel tempCategory = AcnooCategoryModel(
  //     categoryName: categoryNameController.text,
  //     hasSize: variationValues["Size"]!.value,
  //     hasColor: variationValues["Color"]!.value,
  //     hasWeight: variationValues["Weight"]!.value,
  //     hasCapacity: variationValues["Capacity"]!.value,
  //     hasType: variationValues["Type"]!.value,
  //     hasWarranty: variationValues["Warranty"]!.value,
  //     hasModel: variationValues["Model"]!.value,
  //     hasLowStock: variationValues["LowStock"]!.value,
  //     hasExpireDate: variationValues["ExpireDate"]!.value,
  //   );

  //   categoryList.add(tempCategory);

  //   Get.find<CategoryListController>().update();
  // }

  // void handleUpdate({required AcnooCategoryModel oldValue}) {
  //   int index = categoryList.indexWhere((category) => category == oldValue);
  //   AcnooCategoryModel newValue = AcnooCategoryModel(
  //     categoryName: categoryNameController.text,
  //     hasSize: variationValues["Size"]!.value,
  //     hasColor: variationValues["Color"]!.value,
  //     hasWeight: variationValues["Weight"]!.value,
  //     hasCapacity: variationValues["Capacity"]!.value,
  //     hasType: variationValues["Type"]!.value,
  //     hasWarranty: variationValues["Warranty"]!.value,
  //     hasModel: variationValues["Model"]!.value,
  //     hasBrand: variationValues["Brand"]!.value,
  //     hasLowStock: variationValues["Low Stock"]!.value,
  //     hasExpireDate: variationValues["Expire Date"]!.value,
  //   );

  //   if (index != -1) {
  //     categoryList[index] = newValue;
  //     Get.find<CategoryListController>().update();
  //   }
  // }

  //For Brand Validation
  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Brand name cannot be empty';
    }

    String trimmedValue = value.trim();
    for (var category in categoryList) {
      if (category.name.toLowerCase() == trimmedValue.toLowerCase()) {
        return 'Category name already exists';
      }
    }
    return null;
  }

  @override
  void onInit() async {
    isEditMode = Get.arguments['isEditMode'] ?? false;
    categoryList(await categoryRepo.categories);

    editCategoryValue = isEditMode ? Get.arguments['editCategoryValue'] : null;

    // variationValues = {
    //   "Size": editCategoryValue?.hasSize.obs ?? false.obs,
    //   "Color": editCategoryValue?.hasColor.obs ?? false.obs,
    //   "Weight": editCategoryValue?.hasWeight.obs ?? false.obs,
    //   "Capacity": editCategoryValue?.hasCapacity.obs ?? false.obs,
    //   "Type": editCategoryValue?.hasType.obs ?? false.obs,
    //   "Warranty": editCategoryValue?.hasWarranty.obs ?? false.obs,
    //   "Model": editCategoryValue?.hasModel.obs ?? false.obs,
    //   "Brand": editCategoryValue?.hasModel.obs ?? false.obs,
    //   "Low Stock": editCategoryValue?.hasLowStock.obs ?? false.obs,
    //   "Expire Date": editCategoryValue?.hasExpireDate.obs ?? false.obs,
    // };

    super.onInit();
  }

  @override
  void onReady() {
    editCategoryValue = isEditMode ? Get.arguments['editCategoryValue'] : null;
    categoryNameController.text = isEditMode ? editCategoryValue!.name : '';

    super.onReady();
  }
}
