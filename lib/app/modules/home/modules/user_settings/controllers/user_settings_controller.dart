import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import 'package:electronics_pos/services/language/lang_keys.dart';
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

class UserSettingsController extends GetxController {
  final _box = Get.find<AcnooLocalStorageService>();
  final storageKeys = AcnooLocalStorageKeys();
  var bluetoothPrinter= BlueThermalPrinter.instance;
  RxBool isDarkMode = Get.isDarkMode.obs;

  final apiConfig = AcnooAppApi();
  final userInfoRepo = UserInfoRepoSingleton.instance;
  var isConnected = false.obs;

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
        message: LangKeys.someThingWentWrongPleaseTryAgain.tr,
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

  printerListener() {
    bluetoothPrinter.onStateChanged().listen((state) {
      switch (state) {
        case BlueThermalPrinter.CONNECTED:
          isConnected.value = true;
          showScaffoldToast(
            context: Get.context!,
            message: LangKeys.printerConnected.tr,
          );
          break;
        case BlueThermalPrinter.DISCONNECTED:
          isConnected.value = false;
          showScaffoldToast(
            context: Get.context!,
            message: LangKeys.printerDisconnected.tr,
          );
          break;
        case BlueThermalPrinter.DISCONNECT_REQUESTED:
          isConnected.value = false;
          break;
        case BlueThermalPrinter.STATE_TURNING_OFF:
          isConnected.value = false;
          break;
        case BlueThermalPrinter.STATE_OFF:
          isConnected.value = false;
          break;
        case BlueThermalPrinter.STATE_ON:

          break;
        case BlueThermalPrinter.STATE_TURNING_ON:
          isConnected.value = false;
          break;
        case BlueThermalPrinter.ERROR:
          showScaffoldToast(
            context: Get.context!,
            message: LangKeys.printerError.tr,
          );
          break;
        default:
          print(state);
          break;
      }
    });
  }

  Future<void> requestBluetoothPermissions() async {
    var isGranted = await Permission.bluetoothScan.isGranted;

    if (isGranted) {
      printerListener();
      scanForPrinter();
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: LangKeys.permissionDenied.tr,
      );
      await Permission.bluetoothScan.request();
      requestBluetoothPermissions();
    }
  }

  void scanForPrinter() async {
    List<BluetoothDevice> pairedBluetooths = await bluetoothPrinter.getBondedDevices();
    if (pairedBluetooths.isEmpty) {
      showScaffoldToast(
        context: Get.context!,
        message: LangKeys.noPairedPrinterFound.tr,
      );
      return;
    } else {
      //Show Dialog to select printer
      Get.dialog(
        AlertDialog(
          title:  Text(LangKeys.selectPrinter.tr),
          content: Container(
            height: 200,
            width: 200,
            child: ListView.builder(
              itemCount: pairedBluetooths.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(pairedBluetooths[index].name ?? 'Unknown'),
                  onTap: () async {
                    try{
                      var status = await bluetoothPrinter.connect(pairedBluetooths[index]);
                      if(status){
                        showScaffoldToast(
                          context: Get.context!,
                          message: LangKeys.printerConnected.tr,
                        );} else {
                        showScaffoldToast(
                          context: Get.context!,
                          message: LangKeys.failedToConnect.tr,
                        );
                      }
                    }catch(e){
                      showScaffoldToast(
                        context: Get.context!,
                        message: LangKeys.failedToConnect.tr,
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
