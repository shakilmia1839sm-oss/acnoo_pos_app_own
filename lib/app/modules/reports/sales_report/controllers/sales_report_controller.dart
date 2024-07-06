import 'package:electronics_pos/app/widgets/common_widgets.dart';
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
import '../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../data/user_info/user_info_repo.dart';
import '../../../../widgets/generate_pdf.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';

class SalesReportController extends GetxController {
  final salesRepo = SalesRepoSingleton.instance;
  final businessSettings = Get.find<BusinessSettingsRepository>();

  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  String? fromDate;
  String? toDate;
  String? selectedSaleType;

  Map<String, dynamic> filters = <String, dynamic>{
    LangKeys.allSale.tr: null,
    LangKeys.paidSale.tr: 'Paid',
    LangKeys.dueSale.tr: 'Due',
    // 'Loan Sale': 'Loan',
    LangKeys.returnSale.tr: 'Return',
  };

  //------------Sales List Pagination Properties------------//

  final PagingController<int, SaleData> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false;

  num totalSaleAmount = 0;
  num totalSaleDue = 0;
  Future<List<SaleData>> getSalesList(
    int? pageKey, {
    bool generate = false,
  }) async {
    totalSaleAmount = 0;
    totalSaleDue = 0;

    try {
      final _result = await salesRepo.getSaleList(
        nextPage: pageKey?.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedSaleType,
        isReport: generate,
      );

      if (_result != null) {
        _isLastPage = _result.data?.pagination?.currentPage ==
            _result.data?.pagination?.lastPage;

        totalSaleAmount = _result.data?.saleFilterTotal?.first.saleTotal ?? 0;
        totalSaleDue = _result.data?.saleFilterTotal?.first.saleDue ?? 0;
        return _result.data?.pagination?.data ?? [];
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    }

    return [];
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

  Future<void> getPdfSalesReport() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async => await generateSalesReportPdf(
        salesReport: await getSalesList(1, generate: true),
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10),
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );
    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.saleReport.tr);
  }

  Future<void> getPdfSaleReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateSaleReport(
        await getSalesList(1, generate: true),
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
    await Share.shareXFiles([XFile(_data)], text: LangKeys.saleReport.tr);
  }
  //------------Sales List Pagination Properties------------//

  late final searchController = TextEditingController();

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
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
}
