import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../../../services/api_services/api_const.dart';
import '../../../../../../services/storage_service/local_storage_service.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/dashboard_overview/overview_repo.dart';
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../../../../data/business/income_expense/income_expense_repo.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/sales/installment_days/days_repo.dart';
import '../../../../../data/business/sales/installment_type/installment_type_repo.dart';
import '../../../../../data/business/sales/payment_type/payment_type_repo.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/products/brands/brands_repo.dart';
import '../../../../../data/products/capacity/capacity_repo.dart';
import '../../../../../data/products/category/categories_repo.dart';
import '../../../../../data/products/colors/colors_repo.dart';
import '../../../../../data/products/product_brand_model/product_brand_model_repo.dart';
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/purchase/purchase_repo.dart';
import '../../../../../data/products/sizes/sizes_repo.dart';
import '../../../../../data/products/types/types_repo.dart';
import '../../../../../data/products/units/units_repo.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/products/warranty/warranty_repo.dart';
import '../../../../../data/products/weight/weight_repo.dart';
import '../../../../../data/user_info/bank_accounts/banks_repo.dart';
import '../../../../../data/user_info/locale/locale_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';

class UserSettingsController extends GetxController {
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();

  RxBool isDarkMode = Get.isDarkMode.obs;

  final apiConfig = AcnooAppApi();
  final userInfoRepo = UserInfoRepoSingleton.instance;

  void _eraseRepo() {
    // Business Related Repo
    UserInfoRepoSingleton.clearInstance();
    PartiesRepoSingleton.clearInstance();
    PaymentTypesRepoSingleton.clearInstance();
    LocaleRepoSingleton.clearInstance();
    DueListRepoSingleton.clearInstance();
    BanksRepoSingleton.clearInstance();
    IncomeExpenseRepository.dispose();
    Get.delete<BusinessSettingsRepository>(force: true);

    // Product Related Repo
    ProductColorRepoSingleton.dispose();
    ProductSizeRepoSingleton.dispose();
    ProductTypeRepoSingleton.clearInstance();
    ProductRepoSingleton.clearInstance();
    UnitRepositorySingleton.clearInstance();
    WarehouseRepository.dispose();
    ProductBrandModelRepositorySingleton.clearInstance();
    ProductWeightRepoSingleton.clearInstance();
    ProductCategoriesRepoSingleton.clearInstance();
    ProductWarrantyRepoSingleton.clearInstance();
    ProductCapacityRepoSingleton.clearInstance();
    BrandRepositorySingleton.clearInstance();

    // Other Repo
    OverviewRepository.dispose();

    // Sales Releated Repo
    SalesRepoSingleton.clearInstance();
    InstallmentDaysRepoSingleton.clearInstance();
    InstallmentTypeRepoSingleton.clearInstance();

    // Purchase Related Repo
    PurchaseRepoSingleton.clearInstance();
  }

  Future<void> _eraseSavedValues() async {
    await _box.deleteData(storageKeys.bearerToken);
    await _box.deleteData(storageKeys.profileUpdated);
    await _box.deleteData(storageKeys.businessCurrency);
    _eraseRepo();
  }

  Future<void> handleLogout() async {
    var _result = await Get.showOverlay(
      asyncFunction: () async => userInfoRepo.logOut(),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: 'Something went wrong, please try again',
      );
    }

    if (_result >= 200 && _result <= 299) {
      await _eraseSavedValues();
      await Get.putAsync(() => BusinessSettingsRepository().init()).then(
        (value) => Get.offAllNamed('/welcome'),
      );

      return;
    }
  }

  Future<void> requestBluetoothPermissions() async {
    if (await Permission.bluetooth.isGranted &&
        await Permission.bluetoothScan.isGranted &&
        await Permission.bluetoothConnect.isGranted &&
        await Permission.bluetoothAdvertise.isGranted &&
        await Permission.location.isGranted &&
        await Permission.nearbyWifiDevices.isGranted) {
      print('All required permissions already granted.');
      handleThermalPrinterConnection();
    }

    final List<Permission> permissions = [
      Permission.bluetooth,
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.bluetoothAdvertise,
      Permission.location,
      Permission.nearbyWifiDevices
    ];

    final Map<Permission, PermissionStatus> status = await permissions.request();

    bool allGranted = true;
    status.forEach((permission, status) {
      if (!status.isGranted) {
        allGranted = false;
        print('Permission $permission is denied.');
      }
    });

    if (allGranted) {
      handleThermalPrinterConnection();
    } else {
      print('Some permissions are denied.');
      await openAppSettings();
    }
  }

  Future<void> handleThermalPrinterConnection() async {
    var permissionStatus = await Permission.bluetooth.request();
    if (permissionStatus.isGranted) {
      scanForPrinter();
    } else if(
    permissionStatus.isDenied
    ){
      handleThermalPrinterConnection();
    }else {
      showScaffoldToast(
        context: Get.context!,
        message: 'Permission Denied',
      );
    }
  }

  void scanForPrinter() async {
    List<BluetoothInfo> pairedBluetooths = await PrintBluetoothThermal.pairedBluetooths;
    if (pairedBluetooths.isEmpty) {
      showScaffoldToast(
        context: Get.context!,
        message: 'No Paired Printer Found',
      );
      return;
    } else {
      //Show Dialog to select printer
      Get.dialog(
        AlertDialog(
          title: const Text('Select Printer'),
          content: Container(
            height: 200,
            width: 200,
            child: ListView.builder(
              itemCount: pairedBluetooths.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(pairedBluetooths[index].name),
                  onTap: () async {
                     var status = await PrintBluetoothThermal.connect(macPrinterAddress: pairedBluetooths[index].macAdress);
                     if(status){
                       showScaffoldToast(
                         context: Get.context!,
                         message: 'Printer Connected',
                       );} else {
                        showScaffoldToast(
                          context: Get.context!,
                          message: 'Failed to connect',
                        );
                     }
                    Get.back();
                  },
                );
              },
            ),
          ),
        ),
      );
    }
  }

}
