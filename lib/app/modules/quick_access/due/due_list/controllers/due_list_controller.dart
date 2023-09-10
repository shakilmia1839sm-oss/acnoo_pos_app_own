import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/customer_demo.dart';

class DueListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final RxList<AcnooDemoCustomer> customerList =
      AcnooDemoCustomerList.demoCustomers.obs;

  //Filter By Frequency
  List<String> filterFrequency = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];
  RxString selectedFilterFrequency = ''.obs;

  //Tab Items
  late TabController tabController;
  RxList<String> roleList = <String>[].obs;
  void extractRoles() {
    roleList.clear();
    for (var customer in customerList) {
      if (!roleList.contains(customer.role)) {
        roleList.add(customer.role);
      }
    }
  }

  @override
  void onInit() {
    super.onInit();
    selectedFilterFrequency.value = filterFrequency.first;

    extractRoles();
    tabController = TabController(length: roleList.length, vsync: this);
  }

  @override
  void onClose() {
    super.onClose();
    tabController.dispose();
  }
}
