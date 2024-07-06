import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../data/business/income_expense/income_expense_repo.dart';
import '../../../../data/business/income_expense/income_list_model.dart'
    as income;
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/generate_pdf.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';

class IncomeReportController extends GetxController {
  final incomeRepo = IncomeExpenseRepository.getInstance();

  //------------Income List Filter Properties------------//
  RxNum totalIncome = RxNum(0);
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  //------------Income List Filter Properties------------//
  //------------Income List Pagination Properties------------//
  final PagingController<int, income.Datum> pagingController =
      PagingController(firstPageKey: 1);

  bool _isLastPage = false;

  void _calculateOverview(income.IncomeListModel? incomeListModel) {
    if (incomeListModel == null) {
      totalIncome(0);
      return;
    }

    totalIncome(incomeListModel.data?.totalIncome);
  }

  late final incomeSearchController = TextEditingController();
  Future<List<income.Datum>> getIncomeList(
    int pageKey, {
    bool isReport = false,
  }) async {
    try {
      final _result = await incomeRepo.fetchIncomeList(
        nextPage: pageKey.toString(),
        fromDate: fromDate,
        toDate: toDate,
        searchQuery: incomeSearchController.text,
        isReport: isReport,
      );

      _calculateOverview(_result);
      if (_result != null) {
        _isLastPage =
            _result.data?.income?.currentPage == _result.data?.income?.lastPage;

        totalIncome(_result.data?.totalIncome);
        return _result.data?.income?.data ?? [];
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    }
    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getIncomeList(pageKey);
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
  //------------Income List Pagination Properties------------//

  @override
  void onInit() {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    super.onInit();
  }

  Future<void> getIncomeListReport() async {
    var _data = await generateIncomeReportPdf(
        incomeList: pagingController.itemList ?? [],
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10));

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.incomeReport.tr);
  }

  Future<void> getIncomeReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateIncomeReport(
        await getIncomeList(1, isReport: true),
        fromDate: fromDate,
        toDate: toDate,
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.incomeReport.tr);
  }
}
