import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../../core/helpers/extensions.dart';
import '../../../../../../data/business/income_expense/expense_list_model.dart'
    as elm;
import '../../../../../../data/business/income_expense/income_expense_category_model.dart';
import '../../../../../../data/business/income_expense/income_expense_repo.dart';
import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/helper_widgets/loading_widget.dart';

class CreateExpenseController extends GetxController {
  //--------------------Dependencies--------------------//
  final expenseRepo = IncomeExpenseRepository.getInstance();
  //--------------------Dependencies--------------------//
  bool isEditMode = false;
  elm.Datum? editValue;
  void checkIfEditMode(bool mode) {
    if (!mode) return;

    final _data = Get.arguments?['editValue'];

    if (_data != null && _data is elm.Datum) {
      if (_data.expenseDate != null) {
        dateController.text =
            DateFormat('dd/MM/yyyy').format(_data.expenseDate!);
        timeController.text = DateFormat('hh:mm a').format(_data.expenseDate!);
      }
      expenseTitleController.text = _data.sector ?? '';
      expenseCategoryId = _data.incomeExpenseCategoryId;
      selectedPaymentType = _data.paymentType;
      amountController.text = _data.amount?.addCommaSeparator ?? '';
      noteController.text = _data.note ?? '';
    }

    editValue = _data;
  }

  //--------------Form Field Props--------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final dateController = TextEditingController();
  late final timeController = TextEditingController();
  late final expenseTitleController = TextEditingController();
  int? expenseCategoryId;
  String? selectedPaymentType = LangKeys.cash.tr;
  late final amountController = TextEditingController();
  late final noteController = TextEditingController();
  //--------------Form Field Props--------------//

  Future<void> createExpense() async {
    var _result = await Get.showOverlay(
      asyncFunction: () async => expenseRepo.createExpense(
        expenseDate: dateController.text,
        categoryId: expenseCategoryId,
        expenseName: expenseTitleController.text,
        paymentType: selectedPaymentType,
        amount: amountController.text.removeComma,
        note: noteController.text,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      int _statusCode = _result['statusCode'] as int;

      if (_statusCode >= 200 && _statusCode <= 299) {
        Get.back(closeOverlays: true, result: {"update": true});
        return;
      } else {
        showScaffoldToast(
          context: Get.context!,
          message: _result['message']?['message']?.toString() ??
              LangKeys.someThingWentWrongPleaseTryAgain.tr,
        );
        return;
      }
    }
  }

  Future<void> updateExpense() async {
    var _result = await Get.showOverlay(
      asyncFunction: () async => expenseRepo.updateExpense(
        expenseId: editValue!.id!,
        expenseDate: dateController.text,
        categoryId: expenseCategoryId,
        expenseName: expenseTitleController.text,
        paymentType: selectedPaymentType,
        amount: amountController.text.removeComma,
        note: noteController.text,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      int _statusCode = _result['statusCode'] as int;

      if (_statusCode >= 200 && _statusCode <= 299) {
        Get.back(closeOverlays: true, result: {"update": true});
        return;
      } else {
        showScaffoldToast(
          context: Get.context!,
          message: _result['message']?['message']?.toString() ??
            LangKeys.someThingWentWrongPleaseTryAgain.tr,
        );
        return;
      }
    }
  }

  RxList<IncomeExpenseCategory?> expenseCategories =
      <IncomeExpenseCategory?>[].obs;

  void getCategory() {
    final _catList = expenseRepo.incomeExpenseCategory
        .where((element) => element.value?.toLowerCase() == 'expense')
        .toList();
    expenseCategories(_catList);
  }

  @override
  void onInit() {
    dateController.text = DateFormat("dd/MM/yyyy").format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());
    isEditMode = Get.arguments?['isEditMode'] ?? false;
    getCategory();
    checkIfEditMode(isEditMode);
    super.onInit();
  }
}
