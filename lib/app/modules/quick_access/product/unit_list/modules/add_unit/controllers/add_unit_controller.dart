import 'package:electronics_pos/app/data/products/units/units_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../../../../services/language/lang_keys.dart';
import '../../../../../../../data/products/units/units_repo.dart';
import '../../../../../../../widgets/common_widgets.dart';

class AddUnitController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController unitNameController = TextEditingController();

  late RxList<Unit> unitList = RxList<Unit>();
  bool isEditMode = false;
  Unit? editValue = null;

  final unitsRepo = UnitRepositorySingleton.instance;

  Future<void> addUnit({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;
    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          bool result =
              await unitsRepo.createUnit(unitName: unitNameController.text);

          if (result) {
            await unitsRepo.updateUnitList();
            Get.back();
          } else {
            showScaffoldToast(
              context: Get.context!,
              message: LangKeys.someThingWentWrong.tr,
            );
          }
        },
        loadingWidget: loadingWidget,
      );
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: LangKeys.noInterNetConnection.tr,
      );
    }
  }

  Future<void> editUnit(
      {Widget? loadingWidget, required String newValue}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    //Get the Unit id
    int unitID = editValue!.id!;

    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          bool result =
              await unitsRepo.editUnit(unitID: unitID, newValue: newValue);

          if (result) {
            await unitsRepo.updateUnitList();
            Get.back();
          } else {
            showScaffoldToast(
              context: Get.context!,
              message: LangKeys.someThingWentWrong.tr,
            );
          }
        },
        loadingWidget: loadingWidget,
      );
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: LangKeys.noInterNetConnection.tr,
      );
    }
  }

  //For Unit Validation
  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Unit name cannot be empty';
    }

    String trimmedValue = value.trim();
    for (var unit in unitList) {
      if (unit.name?.toLowerCase() == trimmedValue.toLowerCase()) {
        return 'Unit name already exists';
      }
    }
    return null;
  }

  @override
  void onInit() async {
    isEditMode = Get.arguments['isEditMode'] ?? false;
    unitList.value = await unitsRepo.units;

    super.onInit();
  }

  @override
  void onReady() {
    editValue = isEditMode ? Get.arguments['editValue'] : null;
    unitNameController.text = isEditMode ? editValue?.name ?? '' : '';

    super.onReady();
  }
}
