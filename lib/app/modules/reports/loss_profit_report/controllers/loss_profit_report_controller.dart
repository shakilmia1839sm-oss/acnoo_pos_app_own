import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../data/business/sales/sale_loss_profit_model.dart' as slp;
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/generate_pdf.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';

class LossProfitReportController extends GetxController {
  final salesRepo = SalesRepoSingleton.instance;
  final businessSettings = Get.find<BusinessSettingsRepository>();

  RxNum totalProfit = RxNum(0);
  RxNum totalLoss = RxNum(0);
  void calculateOverview(slp.SalesLossProfitModel? lossProfitModel) {
    totalProfit(0);
    totalLoss(0);
    if (lossProfitModel == null) return;
    totalProfit(lossProfitModel.data?.data?.overallTotalProfit ?? 0);

    totalLoss(lossProfitModel.data?.data?.overallTotalLoss ?? 0);
  }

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
    LangKeys.loanSales.tr: 'Loan',
  };
  //------------Sales List Filter Properties------------//

  //------------Sales List Pagination Properties------------//
  final PagingController<int, slp.LossProfit> pagingController =
      PagingController(firstPageKey: 1);

  bool _isLastPage = false;

  Future<List<slp.LossProfit>> getSalesLossProfit(
    int pageKey, {
    bool isReport = false,
  }) async {
    slp.SalesLossProfitModel? _result;
    try {
      _result = await salesRepo.lossProfitList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedFilter,
        isReport: isReport,
      );

      if (_result != null) {
        _isLastPage = _result.data?.pagination?.lastPage ==
            _result.data?.pagination?.currentPage;
        return _result.data?.data?.lossProfit ?? [];
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    } finally {
      calculateOverview(_result);
    }
    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getSalesLossProfit(pageKey);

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
  //------------Sales List Pagination Properties------------//

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    super.onInit();
  }

  Future<void> getPdfLossProfitReport() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async => await generateLossProfitReportPdf(
        lossProfitData: await getSalesLossProfit(1, isReport: true),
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
    await Share.shareXFiles([XFile(_data)], text: LangKeys.profitAndLossReports.tr);
  }

  Future<void> getPdfReturnPurchaseReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateLossProfitReport(
        await getSalesLossProfit(1, isReport: true),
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
    await Share.shareXFiles([XFile(_data)], text: LangKeys.profitAndLossReports.tr);
  }
}
