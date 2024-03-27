import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/products/colors/colors_repo.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../../widgets/common_widgets.dart';

class ProductColorListController extends GetxController {
  final productColorRepo = ProductColorRepoSingleton.getInstance();
  RxBool isLoading = false.obs;

  Future<void> getColors() async {
    isLoading(true);
    await productColorRepo.getColorList().then(
          (value) => isLoading(false),
        );

    print(productColorRepo.productColor.length);
  }

  Future<void> deleteColor(int? colorID) async {
    if (colorID == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await productColorRepo.deleteColor(colorID),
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
  RxBool foundColor = RxBool(false);

  @override
  void onInit() async {
    await getColors().then((_) => update());
    super.onInit();
  }
}
