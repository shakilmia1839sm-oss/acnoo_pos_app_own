import 'package:get/get.dart';

import '../../../../data/customer_demo.dart';

class AllPartiesReportController extends GetxController {
  final RxList<AcnooDemoCustomer> customerList =
      AcnooDemoCustomerList.demoCustomers.obs;

  RxList<String> roleList = <String>[].obs;
  void extractRoles() {
    roleList.clear();
    for (var customer in customerList) {
      if (!roleList.contains(customer.role)) {
        roleList.add(customer.role);
      }
    }
  }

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
    extractRoles();
    selectedFilterByFrequency.value = filterByFrequency.first;
  }
}
