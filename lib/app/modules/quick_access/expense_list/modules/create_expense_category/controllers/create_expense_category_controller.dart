import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../../../data/business/income_expense/income_expense_category_model.dart'
    as iecm;
import '../../../../../../data/business/income_expense/income_expense_repo.dart';
import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/helper_widgets/loading_widget.dart';

class CreateExpenseCategoryController extends GetxController {
  //--------------------Dependencies--------------------//
  final expenseRepo = IncomeExpenseRepository.getInstance();
  //--------------------Dependencies--------------------//

  bool isEditMode = false;
  iecm.IncomeExpenseCategory? editValue;
  void checkIfEditMode(bool mode) {
    if (!mode) return;

    var _data = Get.arguments?['editValue'];

    if (_data == null || _data is! iecm.IncomeExpenseCategory) return;

    editValue = _data;
    categoryNameController.text = editValue?.name ?? '';
  }

  //--------------------Form Field Props--------------------//
  final formKey = GlobalKey<FormState>();
  late final categoryNameController = TextEditingController();
  //--------------------Form Field Props--------------------//

  Future<void> createExpenseCategory() async {
    var _result = await Get.showOverlay(
      asyncFunction: () async => expenseRepo.createCategory(
        categoryName: categoryNameController.text,
        categoryType: 'Expense',
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null || _result is Map<String, dynamic>) {
      int _statusCode = _result['statusCode'];

      if (_statusCode != 201) {
        showScaffoldToast(
          context: Get.context!,
          message: _result['message']?['message']?.toString() ??
              LangKeys.someThingWentWrongPleaseTryAgain.tr,
        );
        return;
      }
      await expenseRepo.getIncomeExpenseCategory(update: true);
      Get.back(closeOverlays: true, result: {'update': true});
    }
  }

  Future<void> updateExpenseCategory() async {
    final _result = await Get.showOverlay(
      asyncFunction: () => expenseRepo.updateCategory(
        categoryId: editValue!.id!,
        categoryName: categoryNameController.text,
        categoryType: 'Expense',
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      final statusCode = _result['statusCode'] as int;

      if (statusCode >= 200 && statusCode <= 299) {
        await expenseRepo.getIncomeExpenseCategory(update: true);
        Get.back(closeOverlays: true, result: {'update': true});
      } else {
        showScaffoldToast(
          context: Get.context!,
          message: _result['message']?['message']?.toString() ??
              LangKeys.someThingWentWrongPleaseTryAgain.tr,
        );
      }
    }
  }

  @override
  void onInit() {
    isEditMode = Get.arguments?['isEditMode'] ?? false;
    checkIfEditMode(isEditMode);
    super.onInit();
  }
}
