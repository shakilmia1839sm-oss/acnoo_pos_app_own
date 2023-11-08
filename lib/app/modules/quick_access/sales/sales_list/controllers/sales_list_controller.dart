import 'package:electronics_pos/app/data/business/sales/sale/sales_repo.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class SalesListController extends GetxController
    with GetTickerProviderStateMixin {
  late TabController tabController;

  final salesRepo = SalesRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getSalesData() async {
    isLoading(true);
    bool complete = await salesRepo.getSalesData();
    complete ? isLoading(false) : isLoading(true);
  }

  void handleTabController() {
    tabController = TabController(length: tabTitle.length, vsync: this);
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

  Future<void> deleteSales(int salesID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await salesRepo.deleteSales(salesID);
          salesRepo.salesList?.data?.sale?.data!
              .removeWhere((sale) => sale.id == salesID);
        } catch (e) {
          print("Error deleting brand: $e");
        }
      },
      loadingWidget: Center(
        child: CircularProgressIndicator(),
      ),
    ).then(
      (value) => update(),
    );
  }

  RxBool foundSale = RxBool(false);
  TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    selectedFilterFrequency(filters.entries.first);
    handleTabController();

    await getSalesData().then(
      (value) {
        handleTabController();
        update();
      },
    );
    super.onInit();
  }
}
