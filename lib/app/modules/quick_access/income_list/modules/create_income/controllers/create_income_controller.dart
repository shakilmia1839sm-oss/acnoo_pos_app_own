import 'package:electronics_pos/app/modules/quick_access/income_list/controllers/income_list_controller.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CreateIncomeController extends GetxController {
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  late RxList<String> incomeCategory;

  @override
  void onInit() {
    super.onInit();
    incomeCategory = Get.find<IncomeListController>().incomeCategory;

    dateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());
  }
}
