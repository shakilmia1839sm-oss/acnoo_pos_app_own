import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../data/business/income_expense/income_expense_repo.dart';
import '../../../../data/business/income_expense/expense_list_model.dart'
    as expense;
import '../../../../data/business/income_expense/income_expense_category_model.dart'
    as iecm;

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';

class ExpenseListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  //------------Dependencies------------//
  final expenseRepo = IncomeExpenseRepository.getInstance();

  bool isLoading = false;
  Future<void> _getApiData() async {
    isLoading = true;
    await expenseRepo.getIncomeExpenseCategory();
  }
  //------------Dependencies------------//

  //------------Expense List Filter Properties------------//
  RxNum totalExpense = RxNum(0);
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  //------------Expense List Filter Properties------------//
  late final tabController = TabController(length: 2, vsync: this);

  //------------Expense List Pagination Properties------------//
  RxList<iecm.IncomeExpenseCategory> expenseCategoryList =
      RxList(<iecm.IncomeExpenseCategory>[]);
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
  Future<List<expense.Datum>> getExpenseList(int pageKey) async {
    try {
      final _result = await expenseRepo.fetchExpenseList(
        nextPage: pageKey.toString(),
        fromDate: fromDate,
        toDate: toDate,
        searchQuery: expenseSearchController.text,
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

  Future<void> deleteExpense(int? expenseId) async {
    if (expenseId == null) return;

    var _result = await Get.showOverlay(
      asyncFunction: () async => expenseRepo.deleteExpense(expenseId),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result == null && _result is! Map<String, dynamic>) {
      showScaffoldToast(
        context: Get.context!,
        message: 'Something went wrong, please try again',
      );
      return;
    }

    int _statusCode = _result['statusCode'];

    if (_statusCode != 204) {
      showScaffoldToast(
        context: Get.context!,
        message: _result["message"]?["message"]?.toString() ?? '',
      );
      return;
    }

    pagingController.refresh();
  }

  Future<void> deleteIncomeExpenseCategory(int? categoryId) async {
    if (categoryId == null) return;

    var _result = await Get.showOverlay(
      asyncFunction: () async => expenseRepo.deleteIncomeExpenseCategory(
        categoryId,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result == null && _result is! Map<String, dynamic>) {
      showScaffoldToast(
        context: Get.context!,
        message: 'Something went wrong, please try again',
      );
      return;
    }

    int _statusCode = _result['statusCode'];

    if (_statusCode != 204) {
      showScaffoldToast(
        context: Get.context!,
        message: _result["message"]?["message"]?.toString() ?? '',
      );
      return;
    }

    await expenseRepo.getIncomeExpenseCategory(update: true);
  }

  @override
  void onInit() async {
    tabController.animation?.addListener(() => update());
    await _getApiData()
        .then((value) => isLoading = false)
        .then(
          (value) => expenseCategoryList(expenseRepo.incomeExpenseCategory
              .where((c) => c.value?.toLowerCase() == 'expense')
              .toList()),
        )
        .then((value) => update());

    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    super.onInit();
  }

  late final categorySearchController = TextEditingController();
  void handleCategorySearch({String? query}) {
    expenseCategoryList.clear();
    if (query == null || query.isEmpty) {
      expenseCategoryList.addAll(expenseRepo.incomeExpenseCategory
          .where((c) => c.value?.toLowerCase() == 'expense')
          .toList());

      return update();
    }

    String _trimmedQuery = query.trim().toLowerCase();

    var _foundList = expenseRepo.incomeExpenseCategory.where((c) {
      bool _isExpense = c.value?.trim().toLowerCase() == 'expense';
      bool _foundCategory =
          (c.name?.trim().toLowerCase().contains(_trimmedQuery) ?? false);
      return _isExpense && _foundCategory;
    });

    expenseCategoryList.addAll(_foundList);
    return update();
  }
}
