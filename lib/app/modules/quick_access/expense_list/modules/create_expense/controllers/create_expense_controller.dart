import 'package:get/get.dart';

import '../../../controllers/expense_list_controller.dart';

class CreateExpenseController extends GetxController {
  late RxList<String> expenseCategory;

  @override
  void onInit() {
    super.onInit();
    expenseCategory = Get.find<ExpenseListController>().expenseCategory;
  }
}
