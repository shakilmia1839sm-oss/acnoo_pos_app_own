import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  Map<String, String> popupMenuOptions = {
    "Category List": '/category-list',
    "Brand List": '/brand-list',
    "Unit List": '/unit-list',
    "Warehouse List": "/warehouse-list",
  };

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
