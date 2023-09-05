import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/customer_demo.dart';

class LedgerDetailsController extends GetxController {
  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();

  late AcnooDemoCustomer customer;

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
    customer = Get.arguments['customer'];
    selectedFilterByFrequency.value = filterByFrequency.first;

    fromDateController.text = DateFormat('dd MMM yyyy')
        .format(DateTime.now().subtract(Duration(days: 2)));

    toDateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
  }
}
