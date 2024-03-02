import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../../../data/business/income_expense/income_expense_repo.dart';
import '../../../../../../data/business/income_expense/income_expense_category_model.dart'
    as iecm;
import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/helper_widgets/loading_widget.dart';

class CreateExpenseCategoryController extends GetxController {
  //--------------------Dependencies--------------------//
  final incomeRepo = IncomeExpenseRepository.getInstance();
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

  Future<void> createIncomeCategory() async {
    var _result = await Get.showOverlay(
      asyncFunction: () async => incomeRepo.createCategory(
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
              'Something went wrong, please try again',
        );
        return;
      }
      await incomeRepo.getIncomeExpenseCategory(update: true);
      Get.back(closeOverlays: true, result: {'update': true});
    }
  }

  Future<void> updateIncomeCategory() async {
    final _result = await Get.showOverlay(
      asyncFunction: () => incomeRepo.updateCategory(
        categoryId: editValue!.id!,
        categoryName: categoryNameController.text,
        categoryType: 'Expense',
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      final statusCode = _result['statusCode'] as int;

      if (statusCode >= 200 && statusCode <= 299) {
        await incomeRepo.getIncomeExpenseCategory(update: true);
        Get.back(closeOverlays: true, result: {'update': true});
      } else {
        showScaffoldToast(
          context: Get.context!,
          message: _result['message']?['message']?.toString() ??
              'Something went wrong, please try again',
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
