import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:invoice_generator/invoice_generator.dart';
import '../../../../../../services/storage_service/local_storage_service.dart';
import '../../../../../data/invoice_print_model.dart' as settings;
import '../../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../../data/products/purchase/purchase_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';

import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class PurchaseListController extends GetxController
    with GetTickerProviderStateMixin {
  final purchaseRepo = PurchaseRepoSingleton.instance;
  var invoiceSettings = settings.InvoicePrintModel();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  final GetStorage _box = GetStorage();

  final _storageKeys = AcnooLocalStorageKeys();
  //------------Purchase List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());

  String? selectedPurchaseType;

  Map<String, dynamic> filters = <String, dynamic>{
    'All Purchase': null,
    'Paid Purchase': 'Paid',
    'Due Purchase': 'Due',
    'Return Purchase': 'Return',
  };
  //------------Purchase List Filter Properties------------//

  //------------Purchase List Pagination Properties------------//
  final PagingController<int, PurchaseData> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false;

  Future<List<PurchaseData>> getPurchaseList(int pageKey) async {
    PurchaseListModel? _data;
    try {
      final result = await purchaseRepo.searchPurchaseList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedPurchaseType,
      );

      if (result != null) {
        _data = result['data'] as PurchaseListModel;
        _isLastPage =
            _data.data?.purchase?.currentPage == _data.data?.purchase?.lastPage;

        return _data.data?.purchase?.data ?? [];
      }
    } catch (error) {
      print('Error fetching purchase list: $error');
    } finally {
      calculateOverview(_data);
    }

    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getPurchaseList(pageKey);

      if (_isLastPage) {
        pagingController.appendLastPage(newItems);
      } else {
        final nextPageKey = pageKey + 1;
        pagingController.appendPage(newItems, nextPageKey);
      }
    } catch (error) {
      pagingController.error = error;
    }
  }
  //------------Purchase List Pagination Properties------------//

  RxNum totalPurchase = RxNum(0);
  RxNum totalDue = RxNum(0);
  void calculateOverview(PurchaseListModel? purchaseListModel) {
    totalPurchase(0);
    totalDue(0);
    if (purchaseListModel == null) return;
    totalPurchase(
        purchaseListModel.data?.purchaseFilterTotal?.first.purchaseTotal ?? 0);

    totalDue(
        purchaseListModel.data?.purchaseFilterTotal?.first.purchaseDue ?? 0);
  }

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    getInvoiceSettings();
    super.onInit();
  }

  Future<String?> handleGeneratingInvoice(PurchaseData purchaseData) async {
    // bool _hasStoragePermission = await aph.getStoragePermission(Get.context!);
    // if (!_hasStoragePermission) return null;

    String? _path;
    await Get.showOverlay(
      asyncFunction: () async {
        _path = await InvoicePDFGenerator.generateInvoicePDF(
          invoiceModel: imh.convertToInvoiceModel(
            userInfo!,
            purchaseData: purchaseData,
          ),
          settingsModel: InvoicePrintSettingsModel(
            companyInfo: PrintCompanyInfo(),
            printerSettings: PrinterSettings(
              normalPrinter: NormalPrinter(
                paperSize: "A4",
                printFooterSettings: PrintFooterSettings(),
              ),
              thermalPrinter: ThermalPrinter(paperSize: "2 INCH"),
            ),
            invoiceItem: PrintInvoiceItem(),
            action: PrintAction(),
          ),
        );
      },
      loadingWidget: AcnooLoadingWidget(),
    );

    return _path;
  }

  //Drawer Settings
  Map<String, Map<String, RxBool>> drawerSettings = {
    'Print Company Info': {
      "Company Name": true.obs,
      "Mobile number": true.obs,
      "Email": true.obs,
      "Address": true.obs,
    },
    'Print Taxes': {
      "Total Item Quantity": true.obs,
      "VAT/GST": true.obs,
    },
    'Action': {
      "Print": true.obs,
      "Pos Print": true.obs,
      "Share": true.obs,
    },
  };

  void getInvoiceSettings() {
    if (_box.read(_storageKeys.invoiceSettings) != null) {
      invoiceSettings = settings.InvoicePrintModel.fromJson(
          jsonDecode(_box.read(_storageKeys.invoiceSettings)));
    } else {
      var data = settings.InvoicePrintModel(
          action: settings.Action(
            print: drawerSettings['Action']!['Print']!.value,
            share: drawerSettings['Action']!['Pos Print']!.value,
            posPrint: drawerSettings['Action']!['Share']!.value,
          ),
          printCompanyInfo: settings.PrintCompanyInfo(
            companyName:
                drawerSettings['Print Company Info']!['Company Name']!.value,
            mobilenumber:
                drawerSettings['Print Company Info']!['Mobile number']!.value,
            address: drawerSettings['Print Company Info']!['Email']!.value,
            email: drawerSettings['Print Company Info']!['Address']!.value,
          ),
          printTaxes: settings.PrintTaxes(
            totalItemQuantity:
                drawerSettings['Print Taxes']!['Total Item Quantity']!.value,
            vatgst: drawerSettings['Print Taxes']!['VAT/GST']!.value,
          ));
      print(jsonEncode(data.toJson()));
      var settingsData = jsonEncode(data.toJson()).toString();
      invoiceSettings =
          settings.InvoicePrintModel.fromJson(jsonDecode(settingsData));
    }
  }
}
