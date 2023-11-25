import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../data/business/sales/sale/sales_repo.dart';

class SalesReportController extends GetxController {
  final salesRepo = SalesRepoSingleton.instance;

  RxList<SaleData> salesList = <SaleData>[].obs;

  RxBool isLoading = false.obs;
  Future<void> getSalesData() async {
    isLoading(true);
    bool complete = await salesRepo.getSalesData();
    await loadMoreSale(loadNew: true);
    complete ? isLoading(false) : isLoading(true);
  }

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

  String? selectedFilter;

  late final TextEditingController searchController = TextEditingController();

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

  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();

  @override
  void onInit() async {
    fromDate = DateFormat('dd/MM/yyyy')
        .format(DateTime.now().subtract(Duration(days: 7)));
    toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    fromDateController.text = fromDate ?? '';
    toDateController.text = toDate ?? '';

    await getSalesData().then((value) {
      update();
    });

    super.onInit();
  }
}
