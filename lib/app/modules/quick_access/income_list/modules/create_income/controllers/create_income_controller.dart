import 'package:electronics_pos/app/modules/quick_access/income_list/controllers/income_list_controller.dart';
import 'package:get/get.dart';

class CreateIncomeController extends GetxController {
  late RxList<String> incomeCategory;

  @override
  void onInit() {
    super.onInit();
    incomeCategory = Get.find<IncomeListController>().incomeCategory;
  }
}
