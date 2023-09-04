import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddPartiesController extends GetxController
    with GetSingleTickerProviderStateMixin {
  List<String> roles = [
    "Retailer",
    "Wholesaler",
    "Supplier",
    "Dealer",
  ];

  late TabController tabController;
  List<String> tabItems = [
    "Balance",
    "Address",
    "Reference",
  ];

  //Party's Basic Info
  TextEditingController partyNameController = TextEditingController();
  TextEditingController partyRoleController = TextEditingController();
  TextEditingController partyTypeController = TextEditingController();

  TextEditingController partyPhoneNumberController = TextEditingController();

  //Balance Tab
  TextEditingController openingBalanceController = TextEditingController();
  RxString balanceType = 'Advanced'.obs;
  TextEditingController creditLimitController = TextEditingController();
  TextEditingController asOfDateController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabItems.length, vsync: this);
    tabController.addListener(() => update());

    asOfDateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
  }
}
