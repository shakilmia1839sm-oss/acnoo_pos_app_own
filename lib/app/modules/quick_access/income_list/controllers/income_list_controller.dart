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

  //Income Category
  RxList<String> incomeCategory = <String>[
    'Man Shoes',
  ].obs;

  @override
  void onInit() {
    super.onInit();
    selectedFilterFrequency.value = filterFrequency.first;
    tabController = TabController(length: tabTitle.length, vsync: this);
    tabController.addListener(() => update());
  }
}
