import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CashTransactionReportController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();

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

    fromDateController.text = DateFormat('dd MMM yyyy')
        .format(DateTime.now().subtract(Duration(days: 2)));

    toDateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
  }
}
