import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ManageStoreOrderController extends GetxController
    with GetSingleTickerProviderStateMixin {
  //Filter By Frequency
  List<String> filterFrequency = [
    'Today',
    'Yesterday',
    'Weekly',
    'Monthly',
  ];
  RxString selectedFilterFrequency = ''.obs;
  late TabController tabController;

  List<String> tabTitle = [
    "All Orders",
    "Pending ",
    "Confirmed",
    "Delivered",
    "Canceled",
  ];

  @override
  void onInit() {
    super.onInit();
    selectedFilterFrequency.value = filterFrequency.first;
    tabController = TabController(length: tabTitle.length, vsync: this);
  }
}
