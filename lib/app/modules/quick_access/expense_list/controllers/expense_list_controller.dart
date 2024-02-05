import 'package:electronics_pos/app/data/business/income%20expense/expense_list_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/helpers/extensions.dart';
import '../../../../data/business/income expense/icome_repo.dart';

class ExpenseListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  List<String> tabTitle = [
    "All Expense",
    "Expense Category",
  ];

  //Filter By Frequency
  List<String> filterFrequency = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];
  RxString selectedFilterFrequency = ''.obs;
  ExpenseListModel? expenseListModel;
  final incomeRepo = IncomeRepository.getInstance();
  //Income Category
  RxList<String> expenseCategory = <String>[
    'Man Shoes',
  ].obs;

  @override
  void onInit() {
    super.onInit();
    initOverviewData("Daily","");
    selectedFilterFrequency.value = filterFrequency.first;
    tabController = TabController(length: tabTitle.length, vsync: this);
    tabController.addListener(() => update());
  }

  Future<void> initOverviewData(String filter,String query) async {
    expenseListModel = ExpenseListModel();
    await incomeRepo.getExpenseList(getFromAndToDate(filter),query).then((itemData) {
      expenseListModel = itemData!;
      update();
    });
  }
}
