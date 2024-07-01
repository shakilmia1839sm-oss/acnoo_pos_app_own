import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../data/products/weight/weight_repo.dart';
import '../../../../../../../data/products/weight/weights_mode.dart';
import '../../../../../../../widgets/common_widgets.dart';

class AddProductWeightController extends GetxController {
  //----------API Data Providers---------//
  final productWeightRepo = ProductWeightRepoSingleton.instance;
  //----------API Data Providers---------//

  //-------------Weight Editing Functions-------------//
  bool isEditMode = false;
  Weight? editValue;
  void checkIfEditMode(bool mode) {
    if (mode) {
      var _argumentValue = Get.arguments?["editValue"] as Weight?;

      if (_argumentValue != null) {
        editValue = _argumentValue;
        weightNameController.text = editValue?.name ?? '';
        update();
      }
    }
  }
  //-------------Weight Editing Functions-------------//

  //-------------Form Field Props-------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController weightNameController =
      TextEditingController();

  //For Weight Validation
  RxList<Weight> WeightList = RxList<Weight>();
  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Weight name cannot be empty';
    }

    String trimmedValue = value.trim();
    for (var Weight in WeightList) {
      if (Weight.name?.toLowerCase() == trimmedValue.toLowerCase()) {
        return 'Weight name already exists';
      }
    }
    return null;
  }
  //-------------Form Field Props-------------//

  //-------------API Function-------------//
  void handleAddWeight(Widget? loadingWidget) => Get.showOverlay(
        asyncFunction: () async {
          bool status = await productWeightRepo.createWeight(
            weightName: weightNameController.text,
          );

          if (status) {
            await productWeightRepo.getWeightList(reload: true);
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

  void handleEditWeight(Widget? loadingWidget) => Get.showOverlay(
        asyncFunction: () async {
          bool status = await productWeightRepo.editWeight(
            weightID: editValue!.id!,
            newWeight: weightNameController.text,
          );

          if (status) {
            await productWeightRepo.getWeightList(reload: true);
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
    WeightList(productWeightRepo.productWeights);
    isEditMode = Get.arguments?['isEditMode'] ?? false;
    checkIfEditMode(isEditMode);
    super.onInit();
  }
}
