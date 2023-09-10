import 'package:flutter/material.dart';

import 'package:get/get.dart';

class SalesListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;

  //Filter By Frequency
  List<String> filterFrequency = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];
  RxString selectedFilterFrequency = ''.obs;

  //Tab Title
  List<String> tabTitle = [
    "Due Sales",
    "Paid Sales",
    "Return Sales",
    "Loan Sales",
  ];

  @override
  void onInit() {
    super.onInit();
    selectedFilterFrequency.value = filterFrequency.first;
    tabController = TabController(length: tabTitle.length + 1, vsync: this);
  }
}
