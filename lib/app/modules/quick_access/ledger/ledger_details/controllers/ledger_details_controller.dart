import 'package:get/get.dart';

import '../../../../../data/customer_demo.dart';

class LedgerDetailsController extends GetxController {
  late AcnooDemoCustomer customer;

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
    customer = Get.arguments['customer'];
    selectedFilterByFrequency.value = filterByFrequency.first;
  }
}
