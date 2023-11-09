import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/business/sales/sale/sales_repo.dart';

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
  List<String> filters = <String>[
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
    'Custom',
  ];
  Rx<String?> selectedFilterFrequency = Rx<String?>(null);

  Future<void> handleFilter(String? value) async {
    isLoading(true);
    bool _complete = await salesRepo.updateSalesList(
      searchQuery: value,
    );
    isLoading(_complete);
  }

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
    selectedFilterFrequency(filters.first);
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
