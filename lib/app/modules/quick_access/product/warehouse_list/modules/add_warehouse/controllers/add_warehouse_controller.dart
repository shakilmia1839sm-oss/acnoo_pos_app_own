import '../../../../../../../data/products/warehouse/warehouse_model.dart';
import '../../../../../../../data/products/warehouse/warehouse_repo.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../../../widgets/common_widgets.dart';

class AddWarehouseController extends GetxController {
  final warehouseRepo = WarehouseRepository.getInstance();

  Warehouse? editWarehouseValue;
  late bool isEditMode;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  //---------Text Editing Controller---------//
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController zipCodeController = TextEditingController();

  Future<void> addWarehouse({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;
    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          // bool result = await warehouseRepo.createWarehouse(
          //   warehouseName: nameController.text,
          //   phoneNumber: phoneController.text,
          //   email: emailController.text,
          //   address: addressController.text,
          //   city: cityController.text,
          //   zipCode: zipCodeController.text,
          // );

          // if (result) {
          //   await warehouseRepo.updateWarehouseList();
          //   Get.back();
          // } else {
          //   showScaffoldToast(
          //     context: Get.context!,
          //     message: 'Something went wrong.',
          //   );
          // }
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

  Future<void> editWarehouse({Widget? loadingWidget}) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    //Get the warehouse id
    int warehouseID = editWarehouseValue!.id!;

    if (hasConnection) {
      Get.showOverlay(
        asyncFunction: () async {
          // bool result = await warehouseRepo.editWarehouse(
          //   warehouseID: warehouseID,
          //   warehouseName: nameController.text,
          //   phoneNumber: phoneController.text,
          //   email: emailController.text,
          //   address: addressController.text,
          //   city: cityController.text,
          //   zipCode: zipCodeController.text,
          // );

          // if (result) {
          //   await warehouseRepo.updateWarehouseList();
          //   Get.back();
          // } else {
          //   showScaffoldToast(
          //     context: Get.context!,
          //     message: 'Something went wrong.',
          //   );
          // }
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

  @override
  void onInit() {
    isEditMode = Get.arguments['isEditMode'] ?? false;
    super.onInit();
  }

  @override
  void onReady() async {
    editWarehouseValue =
        isEditMode ? Get.arguments['editWarehouseValue'] : null;

    if (isEditMode && editWarehouseValue != null) {
      nameController.text = editWarehouseValue?.name ?? '';
      phoneController.text = editWarehouseValue?.phone ?? '';
      emailController.text = editWarehouseValue?.email ?? '';
      addressController.text = editWarehouseValue?.address ?? '';
      cityController.text = editWarehouseValue?.city ?? '';
      zipCodeController.text = editWarehouseValue?.zipCode ?? '';
    }
    super.onReady();
  }
}
