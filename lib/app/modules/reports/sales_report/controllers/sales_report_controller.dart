import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:invoice_generator/invoice_generator.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../data/invoice_print_model.dart' as settings;
import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../data/user_info/user_info_repo.dart';
import '../../../../widgets/generate_pdf.dart';

import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../widgets/helper_widgets/loading_widget.dart';

class SalesReportController extends GetxController {
  final salesRepo = SalesRepoSingleton.instance;
  final businessSettings = Get.find<BusinessSettingsRepository>();

  final GetStorage _box = GetStorage();

  final _storageKeys = AcnooLocalStorageKeys();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  String? fromDate;
  String? toDate;
  var invoiceSettings = settings.InvoicePrintModel();
  String? selectedSaleType;

  Map<String, dynamic> filters = <String, dynamic>{
    'All Sale': null,
    'Paid Sale': 'Paid',
    'Due Sale': 'Due',
    'Loan Sale': 'Loan',
    'Return Sale': 'Return',
  };

  //------------Sales List Pagination Properties------------//

  final PagingController<int, SaleData> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false;

  num totalSaleAmount = 0;
  num totalSaleDue = 0;
  Future<List<SaleData>> getSalesList(int pageKey) async {
    totalSaleAmount = 0;
    totalSaleDue = 0;

    try {
      final result = await salesRepo.searchSalesList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedSaleType,
      );

      if (result != null) {
        var _data = result['data'] as SalesListModel;
        _isLastPage =
            _data.data?.sale?.currentPage == _data.data?.sale?.lastPage;

        totalSaleAmount = _data.data?.saleFilterTotal?.first.saleTotal ?? 0;
        totalSaleDue = _data.data?.saleFilterTotal?.first.saleDue ?? 0;
        return _data.data?.sale?.data ?? [];
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    }

    return [];
  }

  getPdfSalesReport() async {
    // List<List<String>> salesReport = [
    //   ['S.L', 'Date', 'Invoice', 'Name', 'Total', 'Paid', 'Due', 'Status']
    // ];
    // // List<String> tableHeader = [
    // //   'S.L', 'Name', 'Category', 'Sale Price', 'Purchase Price', 'Stock Value', 'Stock', 'Status'
    // // ];
    // for (int i = 0; i < salesList.length; i++) {
    //   salesReport.add([
    //     i.toString(),
    //     salesList[i].saleDate!,
    //     salesList[i].invoice!,
    //     salesList[i].party?.name ?? "N/A",
    //     salesList[i].grandTotal.toString(),
    //     salesList[i].paidAmount.toString(),
    //     salesList[i].dueAmount.toString(),
    //     salesList[i].dueAmount!.toDouble() <= 0 ? "Paid" : "Due",
    //   ]);
    // }
    var data = await generateSalesReportPdf(
        salesReport: pagingController.itemList ?? [],
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10));
    await Share.shareXFiles([XFile(data)], text: 'Sales Report');
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getSalesList(pageKey);

      if (_isLastPage) {
        pagingController.appendLastPage(newItems);
      } else {
        final nextPageKey = pageKey + 1;
        pagingController.appendPage(newItems, nextPageKey);
      }
    } catch (error) {
      pagingController.error = error;
    }
    update();
  }

  //------------Sales List Pagination Properties------------//

  late final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    getInvoiceSettings();
    super.onInit();
  }

  Future<String?> handleGeneratingInvoice(SaleData saleData) async {
    // bool _hasStoragePermission = await aph.getStoragePermission(Get.context!);
    // if (!_hasStoragePermission) return null;

    String? _path;
    await Get.showOverlay(
      asyncFunction: () async {
        _path = await InvoicePDFGenerator.generateInvoicePDF(
          invoiceModel: imh.convertToInvoiceModel(
            userInfo!,
            saleData: saleData,
          ),
          settingsModel: businessSettings.invoicePrintSettingsModel(),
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
