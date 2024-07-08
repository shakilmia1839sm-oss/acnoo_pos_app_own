import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:invoice_generator/invoice_generator.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../data/business/sales/sale/return_sales_model.dart' as rsm;
import '../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../data/user_info/user_info_repo.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/generate_pdf.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';

class ReturnSalesReportController extends GetxController {
  //-------------------Repository-------------------//
  final salesRepo = SalesRepoSingleton.instance;
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  final businessSettings = Get.find<BusinessSettingsRepository>();
  //-------------------Repository-------------------//
  String? fromDate;
  String? toDate;
  String? selectedSaleType;

  Map<String, dynamic> filters = <String, dynamic>{
    LangKeys.allSale.tr: null,
    LangKeys.paidSale.tr: 'Paid',
    LangKeys.dueSale.tr: 'Due',
    LangKeys.loanSale.tr: 'Loan',
    LangKeys.returns: 'Return',
  };

  //------------Sales List Pagination Properties------------//
  late final saleSearchController = TextEditingController();
  final PagingController<int, rsm.SaleReturnData> pagingController =
      PagingController(firstPageKey: 1);

  RxNum totalSaleReturn = RxNum(0);
  Future<List<rsm.SaleReturnData>?> fetchSalesReturnData(
    int pageKey, {
    bool generate = false,
  }) async {
    rsm.SalesReturnListModel? _data;
    try {
      _data = await salesRepo.getReturnSaleList(
        nextPage: pageKey.toString(),
        searchQuery: saleSearchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedSaleType,
        isReport: generate,
      );

      if (_data != null) {
        final _newItems = _data.data?.pagination?.saleReturnList ?? [];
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
      totalSaleReturn(_data?.data?.totalGrandTotal ?? 0);
    } catch (error) {
      pagingController.error = error;
    }
    return null;
  }

  Future<String?> handleGeneratingInvoice(rsm.SaleReturnData returnData) async {
    String? _path;
    await Get.showOverlay(
      asyncFunction: () async {
        _path = await InvoicePDFGenerator.generateInvoicePDF(
          invoiceModel: imh.convertToInvoiceModel(
            userInfo!,
            saleReturn: returnData,
          ),
          settingsModel: businessSettings.invoicePrintSettingsModel(),
        );
      },
      loadingWidget: AcnooLoadingWidget(),
    );

    return _path;
  }

  Future<String?> getPdfReturnSalesReport() async {
    final _path = await Get.showOverlay(
      asyncFunction: () async => await generateSalesReturnReportPdf(
        salesReturnReport: await fetchSalesReturnData(1, generate: true) ?? [],
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10),
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );
    return _path;
  }

  Future<void> getPdfReturnSaleReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateReturnSaleReport(
        await fetchSalesReturnData(1, generate: true) ?? [],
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
    await Share.shareXFiles([XFile(_data)], text: LangKeys.salesReport.tr);
  }
  //------------Sales List Pagination Properties------------//

  @override
  void onInit() {
    pagingController.addPageRequestListener(
      (pageKey) => fetchSalesReturnData(pageKey),
    );
    super.onInit();
  }
}
