import 'package:electronics_pos/app/data/business/income%20expense/expense_list_model.dart' as expense;
import 'package:electronics_pos/app/data/business/income%20expense/income_expense_category_list_model.dart';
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
  expense.ExpenseListModel? expenseListModel;
  final incomeRepo = IncomeRepository.getInstance();
  //Income Category
  RxList<String> expenseCategory = <String>[
    'Man Shoes',
  ].obs;
  var categoryList = <IncomeExpenseCategory>[].obs;
  @override
  void onInit() {
    super.onInit();
    getIncomeExpenseCategory();
    initOverviewData("Daily","");
    selectedFilterFrequency.value = filterFrequency.first;
    tabController = TabController(length: tabTitle.length, vsync: this);
    tabController.addListener(() => update());
  }

  Future<void> getIncomeExpenseCategory() async {
    categoryList.clear();
    await incomeRepo.getCategoryList().then((itemData) {
      if(itemData != null){
        itemData.data!.incomeexpensecategory!.forEach((element) {
          if(element.value == "Expense"){
            categoryList.add(element);
          }
        });
        categoryList.refresh();
      }
      update();
    });
  }


  Future<void> initOverviewData(String filter,String query) async {
    expenseListModel = expense.ExpenseListModel();
    await incomeRepo.getExpenseList(getFromAndToDate(filter),query).then((itemData) {
      expenseListModel = itemData!;
      update();
    });
  }
}
