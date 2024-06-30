import 'package:electronics_pos/app/data/products/brands/brands_model.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../../../data/products/brands/brands_repo.dart';

class AddBrandController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController brandNameController = TextEditingController();

  late RxList<Brand> brandList = RxList<Brand>();
  var modelList = <Model>[].obs;
  bool isEditMode = false;
  Brand? editValue = null;

  final brandsRepo = BrandRepositorySingleton.instance;

  Future<void> addBrand({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;
    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          bool result =
              await brandsRepo.createBrand(brandName: brandNameController.text);

          if (result) {
            await brandsRepo.updateBrandList();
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

  Future<void> editBrand(
      {Widget? loadingWidget, required String newValue}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    //Get the brand id
    int brandID = editValue!.id!;

    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          bool result =
              await brandsRepo.editBrand(brandID: brandID, newValue: newValue);

          if (result) {
            await brandsRepo.updateBrandList();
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

  //For Brand Validation
  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Brand name cannot be empty';
    }

    String trimmedValue = value.trim();
    for (var brand in brandList) {
      if (brand.name?.toLowerCase() == trimmedValue.toLowerCase()) {
        return 'Brand name already exists';
      }
    }
    return null;
  }

  @override
  void onInit() async {
    isEditMode = Get.arguments['isEditMode'] ?? false;
    brandList(await brandsRepo.brands);
    super.onInit();
  }

  @override
  void onReady() {
    editValue = isEditMode ? Get.arguments['editValue'] : null;
    brandNameController.text = isEditMode ? editValue?.name ?? '' : '';

    super.onReady();
  }
}
