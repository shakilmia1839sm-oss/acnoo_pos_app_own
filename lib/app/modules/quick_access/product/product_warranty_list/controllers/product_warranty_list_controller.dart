import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/products/warranty/warranty_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class ProductWarrantyListController extends GetxController {
  //----------API Data Providers---------//
  final productWarrantyRepo = ProductWarrantyRepoSingleton.instance;
  //----------API Data Providers---------//

  //----------API Request Functions---------//
  RxBool isLoading = false.obs;
  Future<void> getWarranty() async {
    isLoading(true);
    await productWarrantyRepo.getWarrantyList().then(
          (value) => isLoading(false),
        );
  }

  Future<void> deleteWarranty(int? warrantyID) async {
    if (warrantyID == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async =>
          await productWarrantyRepo.deleteWarranty(warrantyID),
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
      await productWarrantyRepo.getWarrantyList(reload: true);
      return Get.close(1);
    } else {
      Get.close(1);
      return showScaffoldToast(
        context: Get.context!,
        message: _result['message']?.toString() ?? 'Unknown error.',
      );
    }
  }
  //----------API Request Functions---------//

  late final searchController = TextEditingController();
  RxBool foundWarranty = RxBool(false);

  @override
  void onInit() async {
    await getWarranty().then((_) => update());
    super.onInit();
  }
}
