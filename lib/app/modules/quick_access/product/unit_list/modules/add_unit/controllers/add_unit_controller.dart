import 'package:electronics_pos/app/data/products/units/units_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../../../data/products/units/units_repo.dart';
import '../../../../../../../widgets/common_widgets.dart';
import '../../../controllers/unit_list_controller.dart';

class AddUnitController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController unitNameController = TextEditingController();

  late RxList<Unit> UnitList = RxList<Unit>();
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
            Get.find<UnitListController>().getUnits();
            Get.back();
          } else {
            showScaffoldToast(
              context: Get.context!,
              message: 'Something went wrong.',
            );
          }
        },
        loadingWidget: loadingWidget,
      );
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection',
      );
    }
  }

  Future<void> editUnit(
      {Widget? loadingWidget, required String newValue}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    //Get the Unit id
    int UnitID = editValue!.id;

    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          bool result =
              await unitsRepo.editUnit(unitID: UnitID, newValue: newValue);

          if (result) {
            await unitsRepo.updateUnitList();
            Get.find<UnitListController>().getUnits();
            Get.back();
          } else {
            showScaffoldToast(
              context: Get.context!,
              message: 'Something went wrong.',
            );
          }
        },
        loadingWidget: loadingWidget,
      );
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection',
      );
    }
  }

  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Unit name cannot be empty';
    }

    String trimmedValue = value.trim();
    for (var Unit in UnitList) {
      if (Unit.name.toLowerCase() == trimmedValue.toLowerCase()) {
        return 'Unit name already exists';
      }
    }
    return null;
  }

  @override
  void onInit() async {
    isEditMode = Get.arguments['isEditMode'] ?? false;
    UnitList = await Get.find<UnitListController>().unitList;

    super.onInit();
  }

  @override
  void onReady() {
    editValue = isEditMode ? Get.arguments['editValue'] : null;
    unitNameController.text = isEditMode ? editValue!.name : '';

    super.onReady();
  }
}
