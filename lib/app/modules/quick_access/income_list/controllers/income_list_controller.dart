import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../data/business/income_expense/income_expense_category_model.dart'
    as iecm;
import '../../../../data/business/income_expense/income_expense_repo.dart';
import '../../../../data/business/income_expense/income_list_model.dart'
    as income;
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';

class IncomeListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  //------------Dependencies------------//
  final incomeRepo = IncomeExpenseRepository.getInstance();

  bool isLoading = false;
  Future<void> _getApiData() async {
    isLoading = true;
    await incomeRepo.getIncomeExpenseCategory();
  }
  //------------Dependencies------------//

  //------------Sales List Filter Properties------------//
  RxNum totalIncome = RxNum(0);
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  //------------Income List Filter Properties------------//
  late final tabController = TabController(length: 2, vsync: this);

  //------------Income List Pagination Properties------------//
  RxList<iecm.IncomeExpenseCategory> incomeCategoryList =
      RxList(<iecm.IncomeExpenseCategory>[]);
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
  Future<List<income.Datum>> getIncomeList(int pageKey) async {
    try {
      final _result = await incomeRepo.fetchIncomeList(
        nextPage: pageKey.toString(),
        fromDate: fromDate,
        toDate: toDate,
        searchQuery: incomeSearchController.text,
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

  Future<void> deleteIncome(int? incomeId) async {
    if (incomeId == null) return;

    var _result = await Get.showOverlay(
      asyncFunction: () async => incomeRepo.deleteIncome(incomeId),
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

  Future<void> deleteIncomeExpenseCategory(int? incomeId) async {
    if (incomeId == null) return;

    var _result = await Get.showOverlay(
      asyncFunction: () async => incomeRepo.deleteIncomeExpenseCategory(
        incomeId,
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

    await incomeRepo.getIncomeExpenseCategory(update: true);
  }

  @override
  void onInit() async {
    tabController.animation?.addListener(() => update());
    await _getApiData()
        .then((value) => isLoading = false)
        .then(
          (value) => incomeCategoryList(incomeRepo.incomeExpenseCategory
              .where((c) => c.value?.toLowerCase() == 'income')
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
    incomeCategoryList.clear();
    if (query == null || query.isEmpty) {
      incomeCategoryList.addAll(incomeRepo.incomeExpenseCategory
          .where((c) => c.value?.toLowerCase() == 'income')
          .toList());

      return update();
    }

    String _trimmedQuery = query.trim().toLowerCase();

    var _foundList = incomeRepo.incomeExpenseCategory.where((c) {
      bool _isExpense = c.value?.trim().toLowerCase() == 'income';
      bool _foundCategory =
          (c.name?.trim().toLowerCase().contains(_trimmedQuery) ?? false);
      return _isExpense && _foundCategory;
    });

    incomeCategoryList.addAll(_foundList);
    return update();
  }
}
