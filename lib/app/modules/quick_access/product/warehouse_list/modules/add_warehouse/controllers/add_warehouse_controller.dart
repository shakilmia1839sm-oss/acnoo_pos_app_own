import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../../../../data/products/warehouse/warehouse_model.dart'
    as wm;
import '../../../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../../../widgets/common_widgets.dart';
import '../../../../../../../widgets/helper_widgets/loading_widget.dart';

class AddWarehouseController extends GetxController {
  final warehouseRepo = WarehouseRepository.getInstance();

  wm.Warehouse? editWarehouseValue;
  bool isEditMode = false;
  int? _warehouseId;
  Future<void> _checkIfEdit(bool mode) async {
    if (!mode) return;
    final _data = Get.arguments?['editWarehouseValue'];
    if (_data == null || _data is! wm.Warehouse) return;

    nameController.text = _data.name ?? '';
    phoneController.text = _data.phone ?? '';
    emailController.text = _data.email ?? '';
    addressController.text = _data.address ?? '';
    cityController.text = _data.city ?? '';
    zipCodeController.text = _data.zipCode ?? '';
    _warehouseId = _data.id;
  }

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  //---------Text Editing Controller---------//
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController zipCodeController = TextEditingController();

  Future<void> addWarehouse() async {
    final _result = await Get.showOverlay(
      asyncFunction: () async => await warehouseRepo.createWarehouse(
        warehouseName: nameController.text,
        phoneNumber: phoneController.text,
        email: emailController.text,
        address: addressController.text,
        city: cityController.text,
        zipCode: zipCodeController.text,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      final statusCode = _result['statusCode'] as int?;

      if (statusCode != null && statusCode >= 200 && statusCode <= 299) {
        await warehouseRepo.getWarehouseList(reload: true);
        Get.back(closeOverlays: true, result: true);
        return;
      }
    }

    showScaffoldToast(
      context: Get.context!,
      message: _result != null
          ? (_result['message']?['message']?.toString() ??
              LangKeys.someThingWentWrongPleaseTryAgain.tr)
          : LangKeys.someThingWentWrongPleaseTryAgain.tr,
    );
  }

  Future<void> editWarehouse() async {
    if (_warehouseId == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await warehouseRepo.updateWarehouse(
        warehouseId: _warehouseId!,
        warehouseName: nameController.text,
        phoneNumber: phoneController.text,
        email: emailController.text,
        address: addressController.text,
        city: cityController.text,
        zipCode: zipCodeController.text,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      final statusCode = _result['statusCode'] as int?;

      if (statusCode != null && statusCode >= 200 && statusCode <= 299) {
        await warehouseRepo.getWarehouseList(reload: true);
        Get.back(closeOverlays: true, result: true);
        return;
      }
    }

    showScaffoldToast(
      context: Get.context!,
      message: _result != null
          ? (_result['message']?['message']?.toString() ??
              LangKeys.someThingWentWrongPleaseTryAgain.tr)
          : LangKeys.someThingWentWrongPleaseTryAgain.tr,
    );
  }

  @override
  void onInit() async {
    isEditMode = Get.arguments['isEditMode'] ?? false;
    await _checkIfEdit(isEditMode).then((value) => update());
    super.onInit();
  }
}
