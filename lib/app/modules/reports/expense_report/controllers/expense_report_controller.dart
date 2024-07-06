import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../data/business/income_expense/expense_list_model.dart'
    as expense;
import '../../../../data/business/income_expense/income_expense_repo.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/generate_pdf.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';

class ExpenseReportController extends GetxController {
  final expenseRepo = IncomeExpenseRepository.getInstance();

  //------------Expense List Filter Properties------------//
  RxNum totalExpense = RxNum(0);
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  //------------Expense List Filter Properties------------//

  //------------Expense List Pagination Properties------------//
  final PagingController<int, expense.Datum> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false;

  void _calculateOverview(expense.ExpenseListModel? expenseListModel) {
    if (expenseListModel == null) {
      totalExpense(0);
      return;
    }

    totalExpense(expenseListModel.data?.totalExpense);
  }

  late final expenseSearchController = TextEditingController();
  Future<List<expense.Datum>> getExpenseList(
    int pageKey, {
    bool isReport = false,
  }) async {
    try {
      final _result = await expenseRepo.fetchExpenseList(
        nextPage: pageKey.toString(),
        fromDate: fromDate,
        toDate: toDate,
        searchQuery: expenseSearchController.text,
        isReport: isReport,
      );

      _calculateOverview(_result);
      if (_result != null) {
        _isLastPage = _result.data?.expense?.currentPage ==
            _result.data?.expense?.lastPage;

        totalExpense(_result.data?.totalExpense);
        return _result.data?.expense?.data ?? [];
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    }
    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getExpenseList(pageKey);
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
  //------------Expense List Pagination Properties------------//

  @override
  void onInit() {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    super.onInit();
  }

  Future<void> getExpenseReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateExpenseReport(
        await getExpenseList(1, isReport: true),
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
    await Share.shareXFiles([XFile(_data)], text: LangKeys.profitAndLossReports.tr);
  }

  Future<void> getExpenseListReport() async {
    var _data = await Get.showOverlay(
      asyncFunction: () async => await generateExpenseReportPdf(
        expenseList: pagingController.itemList ?? [],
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
    await Share.shareXFiles([XFile(_data)], text: LangKeys.expenseReport.tr);
  }
}
