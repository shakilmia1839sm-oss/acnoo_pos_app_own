import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../data/products/colors/colors_repo.dart';
import '../../../../../../../data/products/colors/colors_model.dart' as pCm;
import '../../../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../../../../widgets/common_widgets.dart';

class AddNewProductColorController extends GetxController {
  final productColorRepo = ProductColorRepoSingleton.getInstance();
  bool isEditMode = false;
  int? _colorId;
  Future<void> _checkIfEdit(bool mode) async {
    if (!mode) return;

    final _data = Get.arguments?['editValue'];
    if (_data == null || _data is! pCm.ProductColor) return;

    colorNameController.text = _data.name ?? '';
    hexCodeController.text = _data.hexCode ?? '';
    _colorId = _data.id;
  }

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final colorNameController = TextEditingController();
  late final hexCodeController = TextEditingController();

  Future<void> addColor() async {
    final _result = await Get.showOverlay(
      asyncFunction: () async => await productColorRepo.createColor(
        colorName: colorNameController.text,
        hexCode: hexCodeController.text.isEmpty ? null : hexCodeController.text,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      final statusCode = _result['statusCode'] as int?;

      if (statusCode != null && statusCode >= 200 && statusCode <= 299) {
        await productColorRepo.getColorList(reload: true);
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

  Future<void> editColor() async {
    if (_colorId == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await productColorRepo.updateColor(
        colorId: _colorId!,
        colorName: colorNameController.text,
        hexCode: hexCodeController.text.isEmpty ? null : hexCodeController.text,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      final statusCode = _result['statusCode'] as int?;

      if (statusCode != null && statusCode >= 200 && statusCode <= 299) {
        await productColorRepo.getColorList(reload: true);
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
