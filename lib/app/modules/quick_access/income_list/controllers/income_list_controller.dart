import 'package:electronics_pos/app/data/business/income%20expense/icome_repo.dart';
import 'package:electronics_pos/app/data/business/income%20expense/income_list_model.dart';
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
  IncomeListModel? incomeListModel;
  final incomeRepo = IncomeRepository.getInstance();
  //Income Category
  RxList<String> incomeCategory = <String>[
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

  Future<void> initOverviewData(String filter, String? query) async {
    incomeListModel = IncomeListModel();
    await incomeRepo.getIncomeList(getFromAndToDate(filter),query).then((itemData) {
      incomeListModel = itemData!;
      update();
    });
  }
}
