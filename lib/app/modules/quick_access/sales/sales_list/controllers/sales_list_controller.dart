import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:invoice_generator/invoice_generator.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/due_list/due_list_model.dart' as dlm
    show DueParty, BalanceInfo, DueCollect;
import '../../../../../data/business/sales/sale/sales_list_model.dart' as slm;
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/generate_pdf.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../due/model/due_model.dart' as dm;

class SalesListController extends GetxController {
  //------------Repository------------//
  final salesRepo = SalesRepoSingleton.instance;
  final businessSettings = Get.find<BusinessSettingsRepository>();
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  //------------Repository------------//

  //------------Sales List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? selectedFilter;
  //Filter By Frequency
  Map<String, dynamic> filters = <String, dynamic>{
    LangKeys.allSales.tr: null,
    LangKeys.dueSales.tr: 'Due',
    LangKeys.paidSales.tr: 'Paid',
    LangKeys.returnSales.tr: 'Return',
    // 'Loan Sales': 'Loan',
  };
  //------------Sales List Filter Properties------------//

  //------------Sales List Pagination Properties------------//
  final PagingController<int, slm.SaleData> pagingController =
      PagingController(firstPageKey: 1);

  Future<List<slm.SaleData>?> fetchSalesData(
    int pageKey, {
    bool isReport = false,
  }) async {
    slm.SalesListModel? _data;
    try {
      _data = await salesRepo.getSaleList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedFilter,
        isReport: isReport,
      );

      if (_data != null) {
        final _newItems = _data.data?.pagination?.data ?? [];
        if (isReport) return _newItems;

        final isLastPage = _data.data?.pagination?.lastPage ==
            _data.data?.pagination?.currentPage;

        if (isLastPage) {
          pagingController.appendLastPage(_newItems);
        } else {
          final nextPageKey = pageKey + 1;
          pagingController.appendPage(_newItems, nextPageKey);
        }
        calculateOverview(_data);
      }
    } catch (error) {
      pagingController.error = error;
    }
    return null;
  }
  //------------Sales List Pagination Properties------------//

  Future<void> deleteSales(int salesID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await salesRepo.deleteSales(salesID);
        } catch (e) {
          print("Error deleting brand: $e");
        }
      },
      loadingWidget: const AcnooLoadingWidget(),
    ).then(
      (value) => update(),
    );
  }

  RxNum totalSale = RxNum(0);
  RxNum totalDue = RxNum(0);
  RxNum totalReturn = RxNum(0);
  void calculateOverview(slm.SalesListModel? salesListModel) {
    totalSale(0);
    totalDue(0);
    totalReturn(0);
    if (salesListModel == null) return;
    totalSale(salesListModel.data?.saleFilterTotal?.first.saleTotal ?? 0);

    totalDue(salesListModel.data?.saleFilterTotal?.first.saleDue ?? 0);
    totalReturn(salesListModel.data?.saleReturnTotal);
  }

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => fetchSalesData(pageKey),
    );
    super.onInit();
  }

  Future<String?> handleGeneratingInvoice(slm.SaleData saleData) async {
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

  void handleDueCollection(slm.SaleData? saleData) {
    if (saleData == null) return;

    final _dueData = dm.DueData(
      party: dlm.DueParty(
        id: saleData.party?.id,
        name: saleData.party?.name,
        balance: saleData.party?.balance,
        balanceInfo: dlm.BalanceInfo.fromJson(
          saleData.party?.balanceInfo?.toJson() ?? {},
        ),
      ),
      currentDueAmount: saleData.payableDueAmount,
      history: saleData.dueCollects
          ?.map((e) => dlm.DueCollect.fromJson(e.toJson()))
          .toList(),
      invoiceDate: saleData.saleDate,
      invoiceGrandTotal: saleData.grandTotal,
      invoiceID: saleData.id,
      invoiceNumber: (saleData.invoice != null && saleData.prefix != null)
          ? '${saleData.prefix}${saleData.invoice}'
          : null,
      invoicePaidAmount: saleData.paidAmount,
      invoiceTotalDue: saleData.dueAmount,
      totalDuePaidAmount: saleData.paidAllAmount,
      dueType: dm.DueType.SALES,
    );

    Get.toNamed('/due-collection', arguments: {
      'singleCollect': true,
      'dueData': _dueData,
    });
  }

  Future<void> getPdfSalesReport() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async => await generateSalesReportPdf(
        salesReport: (await fetchSalesData(1, isReport: true)) ?? [],
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10),
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );
    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGenerateReportPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.salesReport.tr);
  }

  Future<void> getPdfSaleReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateSaleReport(
        (await fetchSalesData(1, isReport: true)) ?? [],
        fromDate: fromDate,
        toDate: toDate,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGenerateReportPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.purchaseReport.tr);
  }
}
