import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  List<String> popupMenuOptions = [
    "Category List",
    "Brand List",
    "Unit List",
  ];

  late TabController tabController;
  List<String> demoCategory = [
    "Shoes",
    "Watch",
    "Mobile",
  ];

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: demoCategory.length + 1, vsync: this);
  }
}
