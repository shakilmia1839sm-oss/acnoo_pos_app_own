import 'package:electronics_pos/app/data/products/purchase/purchase_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PurchaseListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final purchaseRepo = PurchaseRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getPurchaseData() async {
    isLoading(true);
    bool complete = await purchaseRepo.getPurchaseData();
    complete ? isLoading(false) : isLoading(true);
  }

  late TabController tabController;

  //Filter By Frequency
  List<String> filterFrequency = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];
  RxString selectedFilterFrequency = ''.obs;

  //Tab Title
  List<String> tabTitle = [
    "Due Purchase",
    "Paid Purchase",
    "Return Purchase",
  ];

  @override
  void onInit() async {
    selectedFilterFrequency.value = filterFrequency.first;
    tabController = TabController(length: tabTitle.length + 1, vsync: this);

    await getPurchaseData().then((value) => update());

    super.onInit();
  }
}
