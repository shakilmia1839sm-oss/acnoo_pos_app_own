import 'dart:convert';

import 'package:electronics_pos/app/widgets/generate_pdf.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../data/invoice_print_model.dart' as settings;
import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../data/products/purchase/purchase_repo.dart';
import '../../../../data/user_info/user_info_repo.dart';

class PurchaseReportController extends GetxController {
  final GetStorage _box = GetStorage();

  final _storageKeys = AcnooLocalStorageKeys();
  //-------------Api Repo-------------//
  final purchaseRepo = PurchaseRepoSingleton.instance;
  RxList<PurchaseData> purchaseLists = <PurchaseData>[].obs;
  //-------------Api Repo-------------//
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  String? fromDate;
  String? toDate;
  String? selectedPurchaseType;
  var invoiceSettings = settings.InvoicePrintModel();
  Map<String, dynamic> filters = <String, dynamic>{
    'All Purchase': null,
    'Paid Purchase': 'Paid',
    'Due Purchase': 'Due',
    'Return Purchase': 'Return',
  };

  //------------Purchases List Pagination Properties------------//
  final PagingController<int, PurchaseData> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false;

  num totalPurchaseAmount = 0;
  num totalPurchaseDue = 0;
  Future<List<PurchaseData>> getPurchasesList(int pageKey) async {
    totalPurchaseAmount = 0;
    totalPurchaseDue = 0;

    try {
      final result = await purchaseRepo.searchPurchaseList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedPurchaseType,
      );

      if (result != null) {
        var _data = result['data'] as PurchaseListModel;

        _isLastPage =
            _data.data?.purchase?.lastPage == _data.data?.purchase?.currentPage;
        totalPurchaseAmount =
            _data.data?.purchaseFilterTotal?.first.purchaseTotal ?? 0;
        totalPurchaseDue =
            _data.data?.purchaseFilterTotal?.first.purchaseDue ?? 0;
        purchaseLists.addAll(_data.data?.purchase?.data ?? []);
        purchaseLists.refresh();
        return _data.data?.purchase?.data ?? [];
      }
    } catch (error) {
      print('Error fetching Purchases list: $error');
    }

    return [];
  }

  getPdfPurchaseReport() async {
    List<List<String>> purchaseReport = [
      ['S.L', 'Date', 'Invoice', 'Name', 'Total', 'Paid', 'Due', 'Status']
    ];
    // List<String> tableHeader = [
    //   'S.L', 'Name', 'Category', 'Sale Price', 'Purchase Price', 'Stock Value', 'Stock', 'Status'
    // ];
    for (int i = 0; i < purchaseLists.length; i++) {
      purchaseReport.add([
        i.toString(),
        purchaseLists[i].purchaseDate!.toString(),
        purchaseLists[i].invoice!,
        purchaseLists[i].party?.name ?? "N/A",
        purchaseLists[i].grandTotal.toString(),
        purchaseLists[i].paidAmount.toString(),
        purchaseLists[i].dueAmount.toString(),
        purchaseLists[i].dueAmount!.toDouble() <= 0 ? "Paid" : "Due",
      ]);
    }
    var data = await generatePurchaseReportPdf(
        purchaseReport: purchaseReport,
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10));
    await Share.shareXFiles([XFile(data)], text: 'Purchase Report');
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getPurchasesList(pageKey);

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
  //------------Purchases List Pagination Properties------------//

  late final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    getInvoiceSettings();
    super.onInit();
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
