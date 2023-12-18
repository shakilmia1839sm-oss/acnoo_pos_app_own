import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../../../data/products/brands/brands_repo.dart';
import '../../../../../../../data/products/product_brand_model/product_brand_model_model.dart';
import '../../../../../../../data/products/product_brand_model/product_brand_model_repo.dart';
import '../../../../../../../widgets/common_widgets.dart';

class AddProductBrandModelController extends GetxController {
  //---------API Repos----------//
  final brandsRepo = BrandRepositorySingleton.instance;
  final brandModelRepo = ProductBrandModelRepositorySingleton.instance;
  //---------API Repos----------//

  List<BrandModel> brandModelList = <BrandModel>[];

  //---------Editing Functions----------//
  bool isEditMode = false;
  BrandModel? editValue;
  Future<void> checkIfEditMode(bool mode) async {
    if (mode) {
      var _data = Get.arguments?['editValue'];

      if (_data != null && _data is BrandModel) {
        editValue = _data;

        modelNameController.text = editValue?.name ?? '';
        selectedBrand = editValue?.brandId;
        print(editValue?.id);
        print(editValue?.brandId);
      }
    }
  }
  //---------Editing Functions----------//

  //---------Form Field Controllers----------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController modelNameController =
      TextEditingController();
  //---------Form Field Controllers----------//

  //---------Selected Data----------//
  int? selectedBrand;
  //---------Selected Data----------//

  //--------------Api Requests--------------//
  void addBrandModel({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result =
              await brandModelRepo.createProductBrandModel(
            brandID: selectedBrand!,
            productBrandModelName: modelNameController.text,
          );

          if (result != null) {
            int statusCode = result['statusCode'];
            if (statusCode != 201) {
              showScaffoldToast(
                context: Get.context!,
                message: result['data'].toString(),
              );
            } else {
              await brandModelRepo.updateProductBrandModelList();
              Get.back();
            }
          }
        },
        loadingWidget: loadingWidget,
      );

  void editBrandModel({Widget? loadingWidget}) => Get.showOverlay(
        asyncFunction: () async {
          Map<String, dynamic>? result =
              await brandModelRepo.editProductBrandModel(
            productBrandModelID: editValue!.id!,
            brandID: selectedBrand!,
            newValue: modelNameController.text,
          );

          if (result != null) {
            int statusCode = result['statusCode'];
            if (statusCode != 200) {
              showScaffoldToast(
                context: Get.context!,
                message: result['data'].toString(),
              );
            } else {
              await brandModelRepo.updateProductBrandModelList();
              Get.back();
            }
          }
        },
        loadingWidget: loadingWidget,
      );

  //--------------Api Requests--------------//

  @override
  void onInit() {
    super.onInit();
    brandModelList = brandModelRepo.productBrandModels;

    isEditMode = Get.arguments?['isEditMode'] ?? false;
    checkIfEditMode(isEditMode);
  }
}
