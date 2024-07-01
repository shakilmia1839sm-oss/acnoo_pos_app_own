import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../data/products/capacity/capacities_model.dart';
import '../../../../../../../data/products/capacity/capacity_repo.dart';
import '../../../../../../../widgets/common_widgets.dart';

class AddProductCapacityController extends GetxController {
//----------API Data Providers---------//
  final productCapacityRepo = ProductCapacityRepoSingleton.instance;
  //----------API Data Providers---------//

  //-------------Capacity Editing Functions-------------//
  bool isEditMode = false;
  Capacity? editValue;
  void checkIfEditMode(bool mode) {
    if (mode) {
      var _argumentValue = Get.arguments?["editValue"] as Capacity?;

      if (_argumentValue != null) {
        editValue = _argumentValue;
        capacityNameController.text = editValue?.name ?? '';
        update();
      }
    }
  }
  //-------------Capacity Editing Functions-------------//

  //-------------Form Field Props-------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController capacityNameController =
      TextEditingController();

  //For Capacity Validation
  RxList<Capacity> capacityList = RxList<Capacity>();
  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Capacity name cannot be empty';
    }

    String trimmedValue = value.trim();
    for (var capacity in capacityList) {
      if (capacity.name?.toLowerCase() == trimmedValue.toLowerCase()) {
        return 'Capacity name already exists';
      }
    }
    return null;
  }
  //-------------Form Field Props-------------//

  //-------------API Function-------------//
  void handleAddCapacity(Widget? loadingWidget) => Get.showOverlay(
        asyncFunction: () async {
          bool status = await productCapacityRepo.createCapacity(
            capacityName: capacityNameController.text,
          );

          if (status) {
            await productCapacityRepo.getCapacityList(reload: true);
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

  void handleEditCapacity(Widget? loadingWidget) => Get.showOverlay(
        asyncFunction: () async {
          bool status = await productCapacityRepo.editCapacity(
            capacityID: editValue!.id!,
            newCapacity: capacityNameController.text,
          );

          if (status) {
            await productCapacityRepo.getCapacityList(reload: true);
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
    capacityList(productCapacityRepo.productCapacitys);
    isEditMode = Get.arguments?['isEditMode'] ?? false;
    checkIfEditMode(isEditMode);
    super.onInit();
  }
}
