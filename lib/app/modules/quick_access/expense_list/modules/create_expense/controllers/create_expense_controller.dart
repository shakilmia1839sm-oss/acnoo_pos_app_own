import 'package:electronics_pos/app/data/business/income%20expense/income_expense_category_list_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../controllers/expense_list_controller.dart';

class CreateExpenseController extends GetxController {
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  var categoryList = <IncomeExpenseCategory>[].obs;
  late RxList<String> expenseCategory;

  @override
  void onInit() {
    super.onInit();
    categoryList = Get.find<ExpenseListController>().categoryList;

    dateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());
  }
}
