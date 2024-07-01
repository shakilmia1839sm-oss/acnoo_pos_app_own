import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../data/products/types/types_model.dart';
import '../../../../../../../data/products/types/types_repo.dart';
import '../../../../../../../widgets/common_widgets.dart';

class AddProductTypeController extends GetxController {
  //----------API Data Providers---------//
  final productTypeRepo = ProductTypeRepoSingleton.instance;
  //----------API Data Providers---------//

  //-------------Type Editing Functions-------------//
  bool isEditMode = false;
  Types? editValue;
  void checkIfEditMode(bool mode) {
    if (mode) {
      var _argumentValue = Get.arguments?["editValue"] as Types?;

      if (_argumentValue != null) {
        editValue = _argumentValue;
        typeNameController.text = editValue?.name ?? '';
        update();
      }
    }
  }
  //-------------Type Editing Functions-------------//

  //-------------Form Field Props-------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController typeNameController = TextEditingController();

  //For Type Validation
  RxList<Types> typeList = RxList<Types>();
  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Type name cannot be empty';
    }

    String trimmedValue = value.trim();
    for (var type in typeList) {
      if (type.name?.toLowerCase() == trimmedValue.toLowerCase()) {
        return 'Type name already exists';
      }
    }
    return null;
  }
  //-------------Form Field Props-------------//

  //-------------API Function-------------//
  void handleAddType(Widget? loadingWidget) => Get.showOverlay(
        asyncFunction: () async {
          bool status = await productTypeRepo.createType(
            typeName: typeNameController.text,
          );

          if (status) {
            await productTypeRepo.getTypeList(reload: true);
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

  void handleEditType(Widget? loadingWidget) => Get.showOverlay(
        asyncFunction: () async {
          bool status = await productTypeRepo.editType(
            typeID: editValue!.id!,
            newType: typeNameController.text,
          );

          if (status) {
            await productTypeRepo.getTypeList(reload: true);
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
    typeList(productTypeRepo.productTypes);
    isEditMode = Get.arguments?['isEditMode'] ?? false;
    checkIfEditMode(isEditMode);
    super.onInit();
  }
}
