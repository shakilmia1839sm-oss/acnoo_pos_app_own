import 'package:electronics_pos/app/data/products/brands/brands_model.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../../../data/products/brands/brands_repo.dart';
import '../../../controllers/brand_list_controller.dart';

class AddBrandController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController brandNameController = TextEditingController();

  late RxList<Brand> brandList;
  late bool isEditMode;
  late String editValue;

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
            Get.find<BrandListController>().getBrands();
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

  // void handleBrandAdding() {
  //   if (formKey.currentState!.validate()) {
  //     String trimmedBrandName = brandNameController.text.trim();
  //     brandList.add(trimmedBrandName);
  //     brandNameController.clear();
  //     Get.back();
  //   }
  // }

  String? handleValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Brand name cannot be empty';
    }

    String trimmedValue = value.trim();
    for (var brand in brandList) {
      if (brand.name == trimmedValue) {
        return 'Brand name already exists';
      }
    }
    return null;
  }

  // void handleUpdateBrand({required String oldValue, required String newValue}) {
  //   int index = brandList.indexOf(oldValue);
  //   if (index != -1) {
  //     brandList[index] = newValue;
  //     Get.back();
  //   }
  // }

  @override
  void onInit() async {
    super.onInit();
    isEditMode = Get.arguments['isEditMode'] ?? false;
    editValue = isEditMode ? Get.arguments['editValue'] : '';
    isEditMode ? brandNameController.text = editValue : null;
    brandList = await Get.find<BrandListController>().brandList;
  }
}
