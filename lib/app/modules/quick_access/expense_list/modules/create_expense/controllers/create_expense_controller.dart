import 'package:electronics_pos/app/data/business/income_expense/income_expense_category_model.dart';
import 'package:electronics_pos/app/data/business/income_expense/expense_list_model.dart'
    as expense;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../controllers/expense_list_controller.dart';

class CreateExpenseController extends GetxController {
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController expenseTitleController = TextEditingController();
  final TextEditingController paymentController = TextEditingController();
  final TextEditingController noteController = TextEditingController();
  var selectedPaymentMethod = "Cash".obs;
  // final incomeRepo = IncomeRepository.getInstance();
  var selectedCategory = IncomeExpenseCategory().obs;
  var isEditMode = false.obs;
  var categoryList = <IncomeExpenseCategory>[].obs;
  late RxList<String> expenseCategory;
  var expenseId = 0.obs;

  @override
  void onInit() {
    super.onInit();
    categoryList.addAll(Get.find<ExpenseListController>().categoryList);
    try {
      isEditMode.value = Get.arguments['isEditMode'];
    } catch (e) {}
    if (isEditMode.value) {
      try {
        expense.Data expenses = Get.arguments['editValue'];
        expenseId.value = expenses.id?.toInt() ?? 0;
        expenseTitleController.text = expenses.sector ?? "";
        paymentController.text = expenses.amount?.toString() ?? "";
        noteController.text = expenses.note ?? "";
        selectedPaymentMethod.value = expenses.paymentType ?? "";
        selectedCategory.value = expenses.incomeExpenseCategory == null
            ? categoryList.first
            : categoryList.firstWhere(
                (element) => element.id == expenses.incomeExpenseCategoryId);
        dateController.text = DateFormat('dd/MM/yyyy')
            .format(DateTime.parse(expenses.expenseDate!));
        update();
      } catch (e) {}
    } else {
      selectedCategory.value = categoryList.value.first;
    }
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());
  }

  saveExpense() async {
    Get.showOverlay(
      asyncFunction: () async {
        try {
          if (!isEditMode.value) {
            // await incomeRepo.createExpense(
            //     dateController.text,
            //     expenseTitleController.text,
            //     selectedCategory.value.id!.toString(),
            //     paymentController.text,
            //     selectedPaymentMethod.value,
            //     noteController.text);
          } else {
            // await incomeRepo.updateExpense(
            //     dateController.text,
            //     expenseTitleController.text,
            //     selectedCategory.value.id!.toString(),
            //     paymentController.text,
            //     selectedPaymentMethod.value,
            //     noteController.text,
            //     expenseId.value.toString());
          }
          await Get.find<ExpenseListController>().initOverviewData(
              Get.find<ExpenseListController>().selectedFilterFrequency.value,
              "");
          Get.back();
        } catch (e) {
          FlutterError(e.toString());
        }
      },
      loadingWidget: AcnooLoadingWidget(),
    );
  }
}
