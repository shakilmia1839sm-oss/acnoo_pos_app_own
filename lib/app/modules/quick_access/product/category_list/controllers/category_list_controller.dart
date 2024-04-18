import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/category/categories_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class CategoryListController extends GetxController {
  final categoryRepo = ProductCategoriesRepoSingleton.instance;

  RxBool isLoading = false.obs;

  Future<void> getCategories() async {
    isLoading(true);
    bool complete = await categoryRepo.getCategoryList();
    complete ? isLoading(false) : isLoading(true);
  }

  Future<void> deleteCategory(int? categoryID) async {
    if (categoryID == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await categoryRepo.deleteCategory(categoryID),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: 'Something went wrong!, please try again.',
      );
    }

    int _statusCode = _result['statusCode'];
    if (_statusCode >= 200 && _statusCode <= 299) {
      await categoryRepo.updateCategoryList();
      return Get.close(1);
    } else {
      Get.close(1);
      return showScaffoldToast(
        context: Get.context!,
        message: _result['message']?.toString() ?? 'Unknown error.',
      );
    }
  }

  late final searchController = TextEditingController();
  RxBool foundCategory = RxBool(false);
  @override
  void onInit() async {
    await getCategories().then((value) => update());
    super.onInit();
  }
}
