import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../data/products/category/categories_model.dart';
import '../../../../../../../data/products/category/categories_repo.dart';
import '../../../../../../../widgets/common_widgets.dart';

class AddCategoryController extends GetxController {
  final categoryRepo = ProductCategoriesRepoSingleton.instance;
  late RxList<ProductCategory> categoryList = RxList<ProductCategory>();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController categoryNameController = TextEditingController();

  ProductCategory? editCategoryValue;
  late bool isEditMode;

  void addCategory({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          bool result = await categoryRepo.createCategory(
              categoryName: categoryNameController.text);

          if (result) {
            await categoryRepo.updateCategoryList();
            Get.back();
          } else {
            showScaffoldToast(
              context: Get.context!,
              message: LangKeys.someThingWentWrong.tr,
            );
          }
        },
        loadingWidget: loadingWidget,
      );

  void editCategory({
    Widget? loadingWidget,
    required String newValue,
  }) {
    //Get the category id
    int categoryID = editCategoryValue!.id;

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
            message: LangKeys.someThingWentWrong.tr,
          );
        }
      },
      loadingWidget: loadingWidget,
    );
  }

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
