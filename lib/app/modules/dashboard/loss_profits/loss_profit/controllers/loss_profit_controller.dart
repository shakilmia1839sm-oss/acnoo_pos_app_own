import 'package:electronics_pos/app/data/customer_demo.dart';
import 'package:get/get.dart';

class LossProfitController extends GetxController {
  final RxList<AcnooDemoCustomer> customerList =
      AcnooDemoCustomerList.demoCustomers.obs;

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
