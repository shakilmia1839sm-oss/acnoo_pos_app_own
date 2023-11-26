import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';

class SalesListController extends GetxController
    with GetTickerProviderStateMixin {
  late TabController tabController;

  RxList<SaleData> salesList = <SaleData>[].obs;

  final salesRepo = SalesRepoSingleton.instance;

  String? fromDate;
  String? toDate;
  int? pageNumber = 1;
  Future<bool> loadMoreSale({bool loadNew = false}) async {
    print("GetDataCall$pageNumber");

    try {
      if (loadNew) {
        salesList.clear();
        pageNumber = 1;
      }

      final result = await salesRepo.searchSalesList(
        nextPage: pageNumber?.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
      );

      final data = result?['data'];
      final newData = data?.data?.sale?.data ?? [];

      // Check for duplicates and only add new data
      final uniqueData = newData.where((newItem) =>
          !salesList.any((existingItem) => existingItem.id == newItem.id));

      salesList.addAll(uniqueData);
      salesRepo.saleList = salesList;

      pageNumber = (data?.data?.sale?.currentPage ?? 0) + 1;

      if ((data?.data?.sale?.lastPage ?? 0) < pageNumber!) {
        pageNumber = null;
        return false;
      }

      update();
      return true; // More items can be loaded
    } catch (error) {
      print("Error loading more data: $error");
      return false; // An error occurred
    }
  }

  RxBool isLoading = false.obs;
  Future<void> getSalesData() async {
    isLoading(true);
    bool complete = false;
    await loadMoreSale(loadNew: true)
        .then((value) => complete = true); //salesRepo.getSalesData();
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

  Future<void> handleFilter({
    String? fromDate,
    String? toDate,
    String? searchString,
    String? status,
  }) async {
    isLoading(true);
    salesList.clear();
    Map<String, dynamic>? result = await salesRepo.searchSalesList(
      fromDate: fromDate,
      toDate: toDate,
      searchQuery: searchString,
      filter: status,
    );
    if (result != null) {
      bool _complete = result["loading"];
      if (result['data'] is SalesListModel) {
        final SalesListModel _data = result['data'];
        salesList(_data.data?.sale?.data ?? []);
      }

      isLoading(_complete);
    }
    update();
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
        loadMoreSale(loadNew: true);
        handleTabController();
        update();
      },
    );
    super.onInit();
  }
}
