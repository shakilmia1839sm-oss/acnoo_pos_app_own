import 'package:electronics_pos/app/data/products/sizes/sizes_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../../../data/products/sizes/sizes_model.dart';
import '../../../../../../../widgets/common_widgets.dart';

class AddNewProductSizeController extends GetxController {
  final productSizeRepo = ProductSizesRepoSingleton.instance;
  late RxList<ProductSize?> sizeList = RxList<ProductSize?>();
  bool isEditMode = false;
  ProductSize? editValue = null;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController sizeNameController = TextEditingController();

  Future<void> addSize({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;
    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          bool result = await productSizeRepo.createSize(
            sizeName: sizeNameController.text,
          );

          if (result) {
            await productSizeRepo.updateSizeList();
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

  Future<void> editSize(
      {Widget? loadingWidget, required String newSize}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    //Get the brand id
    int sizeID = editValue!.id!;

    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          bool result = await productSizeRepo.editSize(
            sizeID: sizeID,
            newSize: newSize,
          );

          if (result) {
            await productSizeRepo.updateSizeList();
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

  String? handleSizeNameValidation(String? value) {
    if (value == null || value.isEmpty) {
      return 'Color name cannot be empty';
    }

    String _trimmedValue = value.trim();
    try {
      bool _alreadyExists = sizeList.any(
        (element) =>
            element?.name
                ?.toLowerCase()
                .contains(_trimmedValue.toLowerCase()) ??
            false,
      );
    } catch (e) {}
    return null;
  }

  @override
  void onInit() async {
    isEditMode = Get.arguments['isEditMode'] ?? false;
    sizeList(await productSizeRepo.productSizes);

    super.onInit();
  }

  @override
  void onReady() {
    editValue = isEditMode ? Get.arguments['editValue'] : null;
    sizeNameController.text = isEditMode ? editValue?.name ?? '' : '';

    super.onReady();
  }
}
