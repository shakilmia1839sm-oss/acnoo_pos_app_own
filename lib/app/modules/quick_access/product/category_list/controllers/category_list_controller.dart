import 'package:electronics_pos/app/data/products/category/categories_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/category_model.dart';

class CategoryListController extends GetxController {
  RxList<AcnooCategoryModel> categoryList = <AcnooCategoryModel>[].obs;

  final categoryRepo = ProductCategoriesRepoSingleton.instance;

  RxBool isLoading = false.obs;

  Future<void> getCategories() async {
    isLoading(true);
    bool complete = await categoryRepo.getCategoryList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteCategory(int categoryID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await ProductCategoriesRepoSingleton.instance
              .deleteCategory(categoryID);
          categoryRepo.categories
              .removeWhere((category) => category.id == categoryID);
        } catch (e) {
          print("Error deleting category: $e");
        }
      },
      loadingWidget: Center(
        child: CircularProgressIndicator(),
      ),
    ).then(
      (value) => update(),
    );
  }

  @override
  void onInit() async {
    await getCategories().then((value) => update());
    super.onInit();
  }
}
