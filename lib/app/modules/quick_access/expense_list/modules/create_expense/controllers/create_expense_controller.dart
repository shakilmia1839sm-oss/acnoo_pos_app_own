import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../controllers/expense_list_controller.dart';

class CreateExpenseController extends GetxController {
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  late RxList<String> expenseCategory;

  @override
  void onInit() {
    super.onInit();
    expenseCategory = Get.find<ExpenseListController>().expenseCategory;

    dateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());
  }
}
