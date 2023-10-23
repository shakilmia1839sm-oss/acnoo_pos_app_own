import 'package:electronics_pos/app/data/business/sales/sale/sales_list_model.dart';
import 'package:electronics_pos/app/data/business/sales/sale/sales_repo.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class SalesListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;

  final salesRepo = SalesRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getSalesData() async {
    isLoading(true);
    bool complete = await salesRepo.getSalesData();
    complete ? isLoading(false) : isLoading(true);
  }

  Map<String, List<SaleData>> groupedSalesList = {};
  void handleGroupingSale() {
    groupedSalesList.clear();
    if (salesRepo.salesList?.data.sale != null &&
        salesRepo.salesList!.data.sale.data.isNotEmpty) {
      for (var sale in salesRepo.salesList!.data.sale.data) {
        String saleStatus = sale.dueAmount <= 0 ? "Paid Sales" : "Due Sales";
        groupedSalesList.putIfAbsent(saleStatus, () => <SaleData>[]);
        groupedSalesList[saleStatus]!.add(sale);
        print(groupedSalesList.keys);
        update();
      }
    }
  }

  //Filter By Frequency
  Map<String, DateTime> filters = {
    'Daily': DateTime.now(),
    'Weekly': DateTime.now().subtract(Duration(days: 7)),
    'Monthly': DateTime(DateTime.now().year, DateTime.now().month, 1),
    'Yearly': DateTime(DateTime.now().year, 1, 1),
  };

  Rx<MapEntry<String, DateTime>?> selectedFilterFrequency =
      Rx<MapEntry<String, DateTime>?>(null);

  //Tab Title
  List<String> tabTitle = [
    "All Sales",
    "Due Sales",
    "Paid Sales",
    "Return Sales",
    "Loan Sales",
  ];

  @override
  void onInit() async {
    selectedFilterFrequency(filters.entries.first);

    tabController = TabController(length: tabTitle.length, vsync: this);
    await getSalesData().then(
      (value) {
        handleGroupingSale();
        update();
      },
    );
    super.onInit();
  }
}
