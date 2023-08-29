import 'package:get/get.dart';

class ExpenseCategoryReportController extends GetxController {
  List<String> filterByFrequency = [
    "Daily",
    "Weekly",
    "Monthly",
    "Yearly",
  ];
  RxString selectedFilterByFrequency = ''.obs;

  @override
  void onInit() {
    super.onInit();

    selectedFilterByFrequency.value = filterByFrequency.first;
  }
}
