import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/products/colors/colors_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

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

  Future<void> deleteColor(int? brandID) async {
    if (brandID == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await productColorRepo.deleteColor(brandID),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.someThingWentWrongPleaseTryAgain.tr,
      );
    }

    int _statusCode = _result['statusCode'];
    if (_statusCode >= 200 && _statusCode <= 299) {
      await productColorRepo.getColorList(reload: true);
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
  RxBool foundColor = RxBool(false);

  @override
  void onInit() async {
    await getColors().then((_) => update());
    super.onInit();
  }
}
