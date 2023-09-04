import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class StockListController extends GetxController {
  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();

  List<String> filterByCategory = [
    "Ball Pen",
    "Shoes",
    "Watch",
    "Mobile",
    'Women Cloths'
  ];
  RxString selectedFilterByCategory = ''.obs;

  @override
  void onInit() {
    super.onInit();
    selectedFilterByCategory.value = filterByCategory.first;
    fromDateController.text = DateFormat('dd MMM yyyy')
        .format(DateTime.now().subtract(Duration(days: 2)));

    toDateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
  }
}
