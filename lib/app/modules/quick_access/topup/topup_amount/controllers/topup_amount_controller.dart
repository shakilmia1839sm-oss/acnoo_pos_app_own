import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class TopupAmountController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  final GetStorage box = GetStorage();
  RxDouble topUpBalance = RxDouble(0);

  Rx<MapEntry<String, String>?> selectedOperator =
      Rx<MapEntry<String, String>?>(null);

  List<String> tabItems = [
    "Amount",
    "Internet",
    "Minutes",
    "SMS",
    "Bundle",
  ];

  @override
  void onInit() async {
    super.onInit();
    tabController = TabController(length: tabItems.length, vsync: this);
    tabController.addListener(() => update());
    topUpBalance.value = await box.read('topUpBalance') ?? 0;
    selectedOperator.value = await Get.arguments['operator'];
  }
}
