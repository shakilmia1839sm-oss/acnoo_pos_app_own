import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../../core/helpers/extensions.dart';
import '../../../../../../data/business/income_expense/income_expense_category_model.dart';
import '../../../../../../data/business/income_expense/income_expense_repo.dart';
import '../../../../../../data/business/income_expense/income_list_model.dart'
    as ilm;
import '../../../../../../widgets/common_widgets.dart';
import '../../../../../../widgets/helper_widgets/loading_widget.dart';

class CreateIncomeController extends GetxController {
  //--------------------Dependencies--------------------//
  final incomeRepo = IncomeExpenseRepository.getInstance();
  //--------------------Dependencies--------------------//
  bool isEditMode = false;
  ilm.Datum? editValue;
  void checkIfEditMode(bool mode) {
    if (!mode) return;

    final _data = Get.arguments?['editValue'];

    if (_data != null && _data is ilm.Datum) {
      if (_data.incomeDate != null) {
        dateController.text =
            DateFormat('dd/MM/yyyy').format(_data.incomeDate!);
        timeController.text = DateFormat('hh:mm a').format(_data.incomeDate!);
      }
      incomeTitleController.text = _data.sector ?? '';
      incomeCategoryId = _data.incomeExpenseCategoryId;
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
  late final incomeTitleController = TextEditingController();
  int? incomeCategoryId;
  String? selectedPaymentType = LangKeys.cash.tr;
  late final amountController = TextEditingController();
  late final noteController = TextEditingController();
  //--------------Form Field Props--------------//

  Future<void> createIncome() async {
    var _result = await Get.showOverlay(
      asyncFunction: () async => incomeRepo.createIncome(
        incomeDate: dateController.text,
        categoryId: incomeCategoryId,
        incomeName: incomeTitleController.text,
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
              'Somethign went wrong, please try again',
        );
        return;
      }
    }
  }

  Future<void> updateIncome() async {
    var _result = await Get.showOverlay(
      asyncFunction: () async => incomeRepo.updateIncome(
        incomeId: editValue!.id!,
        incomeDate: dateController.text,
        categoryId: incomeCategoryId,
        incomeName: incomeTitleController.text,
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
              'Somethign went wrong, please try again',
        );
        return;
      }
    }
  }

  RxList<IncomeExpenseCategory?> incomeCategories =
      <IncomeExpenseCategory?>[].obs;

  void getCategory() {
    final _catList = incomeRepo.incomeExpenseCategory
        .where((element) => element.value?.toLowerCase() == 'income')
        .toList();
    incomeCategories(_catList);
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
