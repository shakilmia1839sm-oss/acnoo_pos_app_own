import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CashflowReportController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;

  List<String> filterByFrequency = [
    "Daily",
    "Weekly",
    "Monthly",
    "Yearly",
  ];
  RxString selectedFilterByFrequency = ''.obs;

  @override
  void onInit() {
    super.onInit();
    selectedFilterByFrequency.value = filterByFrequency.first;
    tabController = TabController(length: 2, vsync: this);
  }
}
