import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:invoice_generator/invoice_generator.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../../services/language/lang_keys.dart';
import '../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../data/products/purchase/purchase_repo.dart';
import '../../../../data/products/purchase/purchase_return_list_model.dart'
    as prlm;
import '../../../../data/user_info/user_info_repo.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/generate_pdf.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';

class ReturnPurchaseReportController extends GetxController {
  //-------------------Repository-------------------//
  final purchaseRepo = PurchaseRepoSingleton.instance;
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  final businessSettings = Get.find<BusinessSettingsRepository>();
  //-------------------Repository-------------------//
  String? fromDate;
  String? toDate;
  String? selectedPurchaseType;

  Map<String, dynamic> filters = <String, dynamic>{
    LangKeys.allPurchase.tr: null,
    LangKeys.paidPurchase.tr: 'Paid',
    LangKeys.duePurchase.tr: 'Due',
    // 'Loan Purchase': 'Loan',
    LangKeys.returnPurchase.tr: 'Return',
  };

  //------------Sales List Pagination Properties------------//
  late final searchController = TextEditingController();
  final PagingController<int, prlm.PurchaseReturn> pagingController =
      PagingController(firstPageKey: 1);

  RxNum totalPurchaseReturn = RxNum(0);
  Future<List<prlm.PurchaseReturn>?> fetchPurchaseReturnData(
    int pageKey, {
    bool generate = false,
  }) async {
    prlm.PurchaseReturnListModel? _data;
    try {
      _data = await purchaseRepo.getReturnPurchaseList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        isReport: generate,
      );

      if (_data != null) {
        final _newItems = _data.data?.pagination?.purchaseReturnList ?? [];
        final _isLastPage = _data.data?.pagination?.lastPage ==
            _data.data?.pagination?.currentPage;

        if (generate) return _newItems;

        if (_isLastPage) {
          pagingController.appendLastPage(_newItems);
        } else {
          final nextPageKey = pageKey + 1;
          pagingController.appendPage(_newItems, nextPageKey);
        }
      }
      totalPurchaseReturn(_data?.data?.totalGrandTotal ?? 0);
    } catch (error) {
      pagingController.error = error;
    }

    return null;
  }

  Future<String?> handleGeneratingInvoice(
      prlm.PurchaseReturn returnData) async {
    String? _path;
    await Get.showOverlay(
      asyncFunction: () async {
        _path = await InvoicePDFGenerator.generateInvoicePDF(
          invoiceModel: imh.convertToInvoiceModel(
            userInfo!,
            purchaseReturn: returnData,
          ),
          settingsModel: businessSettings.invoicePrintSettingsModel(),
        );
      },
      loadingWidget: AcnooLoadingWidget(),
    );

    return _path;
  }

  Future<String?> getPdfReturnPurchaseReport() async {
    final _path = await Get.showOverlay(
      asyncFunction: () async => await generatePurchaseReturnReportPdf(
        purchaseReturnReport:
            await fetchPurchaseReturnData(1, generate: true) ?? [],
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10),
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );
    return _path;
  }

  Future<void> getPdfReturnPurchaseReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateReturnPurchaseReport(
        await fetchPurchaseReturnData(1, generate: true) ?? [],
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
    await Share.shareXFiles([XFile(_data)],
        text: LangKeys.returnPurchaseReport.tr);
  }
  //------------Sales List Pagination Properties------------//

  @override
  void onInit() {
    pagingController.addPageRequestListener(
      (pageKey) => fetchPurchaseReturnData(pageKey),
    );
    super.onInit();
  }
}
