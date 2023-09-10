import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PurchaseListController extends GetxController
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
    "Due Purchase",
    "Paid Purchase",
    "Return Purchase",
  ];

  @override
  void onInit() {
    super.onInit();
    selectedFilterFrequency.value = filterFrequency.first;
    tabController = TabController(length: tabTitle.length + 1, vsync: this);
  }
}
