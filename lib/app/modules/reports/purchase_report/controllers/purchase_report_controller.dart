import 'dart:convert';

import 'package:electronics_pos/app/widgets/generate_pdf.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:invoice_generator/invoice_generator.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../../services/storage_service/local_storage_service.dart';
import '../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../data/invoice_print_model.dart' as settings;
import '../../../../data/products/purchase/purchase_list_model.dart';
import '../../../../data/products/purchase/purchase_repo.dart';
import '../../../../data/user_info/user_info_repo.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';

class PurchaseReportController extends GetxController {
  final GetStorage _box = GetStorage();

  final _storageKeys = AcnooLocalStorageKeys();
  //-------------Api Repo-------------//
  final purchaseRepo = PurchaseRepoSingleton.instance;
  final businessSettings = Get.find<BusinessSettingsRepository>();
  //-------------Api Repo-------------//
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  String? fromDate;
  String? toDate;
  String? selectedPurchaseType;
  var invoiceSettings = settings.InvoicePrintModel();
  Map<String, dynamic> filters = <String, dynamic>{
    LangKeys.allPurchase.tr: null,
    LangKeys.paidPurchase.tr: 'Paid',
    LangKeys.duePurchase.tr: 'Due',
    LangKeys.returnPurchase.tr: 'Return',
  };

  //------------Purchases List Pagination Properties------------//
  final PagingController<int, PurchaseData> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false;

  num totalPurchaseAmount = 0;
  num totalPurchaseDue = 0;
  Future<List<PurchaseData>> getPurchasesList(
    int pageKey, {
    bool generate = false,
  }) async {
    totalPurchaseAmount = 0;
    totalPurchaseDue = 0;

    try {
      final result = await purchaseRepo.searchPurchaseList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedPurchaseType,
        isReport: generate,
      );

      if (result != null) {
        var _data = result['data'] as PurchaseListModel;

        _isLastPage = _data.data?.pagination?.lastPage ==
            _data.data?.pagination?.currentPage;
        totalPurchaseAmount =
            _data.data?.purchaseFilterTotal?.first.purchaseTotal ?? 0;
        totalPurchaseDue =
            _data.data?.purchaseFilterTotal?.first.purchaseDue ?? 0;

        return _data.data?.pagination?.purchaseList ?? [];
      }
    } catch (error) {
      print('Error fetching Purchases list: $error');
    }

    return [];
  }

  Future<void> getPdfPurchaseReport() async {
    final _data = await generatePurchaseReportPdf(
        purchaseReport: await getPurchasesList(1, generate: true),
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10));

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.purchaseReport.tr);
  }

  Future<void> getPdfPurchaseReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generatePurchaseReport(
        await getPurchasesList(1, generate: true),
        fromDate: fromDate,
        toDate: toDate,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.purchaseReport.tr);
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

  Future<String?> handleGeneratingInvoice(PurchaseData purchaseData) async {
    final _path = await Get.showOverlay(
      asyncFunction: () async => await InvoicePDFGenerator.generateInvoicePDF(
        invoiceModel: imh.convertToInvoiceModel(
          userInfo!,
          purchaseData: purchaseData,
        ),
        settingsModel: businessSettings.invoicePrintSettingsModel(),
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    return _path;
  }

  late final searchController = TextEditingController();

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
