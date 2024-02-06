import 'package:electronics_pos/app/data/business/income%20expense/icome_repo.dart';
import 'package:electronics_pos/app/data/business/income%20expense/income_expense_category_list_model.dart';
import 'package:electronics_pos/app/data/business/income%20expense/income_list_model.dart' as income;
import 'package:electronics_pos/app/modules/reports/income_report/bindings/income_report_binding.dart';
import 'package:electronics_pos/core/helpers/extensions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class IncomeListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  List<String> tabTitle = [
    "All Income",
    "Income Category",
  ];

  //Filter By Frequency
  List<String> filterFrequency = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];
  RxString selectedFilterFrequency = ''.obs;
  income.IncomeListModel? incomeListModel;
  final incomeRepo = IncomeRepository.getInstance();
  //Income Category
  RxList<String> incomeCategory = <String>[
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
          if(element.value == "Income"){
            categoryList.add(element);
          }
        });
        categoryList.refresh();
      }
      update();
    });
  }

  Future<void> initOverviewData(String filter, String? query) async {
    incomeListModel = income.IncomeListModel();
    await incomeRepo.getIncomeList(getFromAndToDate(filter),query).then((itemData) {
      incomeListModel = itemData!;
      update();
    });
  }
}
