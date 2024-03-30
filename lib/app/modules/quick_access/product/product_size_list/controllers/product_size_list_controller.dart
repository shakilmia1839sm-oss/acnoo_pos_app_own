import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../../data/products/sizes/sizes_repo.dart';

class ProductSizeListController extends GetxController {
  final productSizeRepo = ProductSizeRepoSingleton.getInstance();

  RxBool isLoading = false.obs;

  Future<void> getSizes() async {
    isLoading(true);
    await productSizeRepo.getSizeList().then(
          (value) => isLoading(false),
        );

    print(productSizeRepo.productSize.length);
  }

  Future<void> deleteSize(int? sizeID) async {
    if (sizeID == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await productSizeRepo.deleteSize(sizeID),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      showScaffoldToast(
        context: Get.context!,
        message: _result['message']?.toString() ??
            'Something went wrong, please try again',
      );
    }
    update();
  }

  late final searchController = TextEditingController();
  RxBool foundSize = RxBool(false);

  @override
  void onInit() async {
    await getSizes().then((_) => update());
    super.onInit();
  }
}
