import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../data/products/sizes/sizes_model.dart' as pSm;
import '../../../../../../../data/products/sizes/sizes_repo.dart';
import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/helper_widgets/loading_widget.dart';

class AddNewProductSizeController extends GetxController {
  final productSizeRepo = ProductSizeRepoSingleton.getInstance();
  bool isEditMode = false;
  int? _colorId;
  Future<void> _checkIfEdit(bool mode) async {
    if (!mode) return;

    final _data = Get.arguments?['editValue'];
    if (_data == null || _data is! pSm.ProductSize) return;

    sizeNameController.text = _data.name ?? '';

    _colorId = _data.id;
  }

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final sizeNameController = TextEditingController();

  Future<void> addSize() async {
    final _result = await Get.showOverlay(
      asyncFunction: () async => await productSizeRepo.createSize(
        sizeName: sizeNameController.text,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      final statusCode = _result['statusCode'] as int?;

      if (statusCode != null && statusCode >= 200 && statusCode <= 299) {
        await productSizeRepo.getSizeList(reload: true);
        Get.back(closeOverlays: true, result: true);
        return;
      }
    }

    showScaffoldToast(
      context: Get.context!,
      message: _result != null
          ? (_result['message']?['message']?.toString() ??
              'Something went wrong, please try again')
          : 'Something went wrong, please try again',
    );
  }

  Future<void> editSize() async {
    if (_colorId == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await productSizeRepo.updateSize(
        sizeId: _colorId!,
        sizeName: sizeNameController.text,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      final statusCode = _result['statusCode'] as int?;

      if (statusCode != null && statusCode >= 200 && statusCode <= 299) {
        await productSizeRepo.getSizeList(reload: true);
        Get.back(closeOverlays: true, result: true);
        return;
      }
    }

    showScaffoldToast(
      context: Get.context!,
      message: _result != null
          ? (_result['message']?['message']?.toString() ??
              'Something went wrong, please try again')
          : 'Something went wrong, please try again',
    );
  }

  @override
  void onInit() async {
    isEditMode = Get.arguments['isEditMode'] ?? false;
    await _checkIfEdit(isEditMode).then((value) => update());
    super.onInit();
  }
}
