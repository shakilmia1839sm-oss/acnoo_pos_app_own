import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../data/products/warranty/warranty_model.dart';
import '../../../../../../../data/products/warranty/warranty_repo.dart';
import '../../../../../../../widgets/common_widgets.dart';

class AddProductWarrantyController extends GetxController {
  //----------API Data Providers---------//
  final productWarrantyRepo = ProductWarrantyRepoSingleton.instance;
  //----------API Data Providers---------//

  //-------------Warranty Editing Functions-------------//
  bool isEditMode = false;
  Warranty? editValue;
  void checkIfEditMode(bool mode) {
    if (mode) {
      var _argumentValue = Get.arguments?["editValue"] as Warranty?;

      if (_argumentValue != null) {
        editValue = _argumentValue;
        WarrantyNameController.text = editValue?.name ?? '';
        update();
      }
    }
  }
  //-------------Warranty Editing Functions-------------//

  //-------------Form Field Props-------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController WarrantyNameController =
      TextEditingController();

  //For Warranty Validation
  RxList<Warranty> WarrantyList = RxList<Warranty>();
  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Warranty name cannot be empty';
    }

    String trimmedValue = value.trim();
    for (var Warranty in WarrantyList) {
      if (Warranty.name?.toLowerCase() == trimmedValue.toLowerCase()) {
        return 'Warranty name already exists';
      }
    }
    return null;
  }
  //-------------Form Field Props-------------//

  //-------------API Function-------------//
  void handleAddWarranty(Widget? loadingWidget) => Get.showOverlay(
        asyncFunction: () async {
          bool status = await productWarrantyRepo.createWarranty(
            WarrantyName: WarrantyNameController.text,
          );

          if (status) {
            await productWarrantyRepo.getWarrantyList(reload: true);
            Get.back(closeOverlays: true);
          } else {
            showScaffoldToast(
              context: Get.context!,
              message: LangKeys.someThingWentWrongPleaseTryAgain.tr,
            );
          }
        },
        loadingWidget: loadingWidget,
      );

  void handleEditWarranty(Widget? loadingWidget) => Get.showOverlay(
        asyncFunction: () async {
          bool status = await productWarrantyRepo.editWarranty(
            warrantyID: editValue!.id!,
            newWarranty: WarrantyNameController.text,
          );

          if (status) {
            await productWarrantyRepo.getWarrantyList(reload: true);
            Get.back(closeOverlays: true);
          } else {
            showScaffoldToast(
              context: Get.context!,
              message: LangKeys.someThingWentWrongPleaseTryAgain.tr,
            );
          }
        },
        loadingWidget: loadingWidget,
      );
  //-------------API Function-------------//

  @override
  void onInit() {
    WarrantyList(productWarrantyRepo.productWarrantys);
    isEditMode = Get.arguments?['isEditMode'] ?? false;
    checkIfEditMode(isEditMode);
    super.onInit();
  }
}
