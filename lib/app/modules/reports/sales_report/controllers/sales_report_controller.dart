import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../data/business/sales/sale/sales_repo.dart';

class SalesReportController extends GetxController {
  final salesRepo = SalesRepoSingleton.instance;

  List<SaleData> salesList = [];

  RxBool isLoading = false.obs;
  Future<void> getSalesData() async {
    isLoading(true);
    bool complete = await salesRepo.getSalesData();
    complete ? isLoading(false) : isLoading(true);
  }

  DateTime? fromDate;
  DateTime? toDate;
  String? selectedFilter;

  Future<void> handleFilter({
    String? searchString,
    String? status,
  }) async {
    isLoading(true);
    Map<String, dynamic>? result = await salesRepo.searchSalesList(
      fromDate:
          fromDate == null ? null : DateFormat('dd/MM/yyyy').format(fromDate!),
      toDate: toDate == null ? null : DateFormat('dd/MM/yyyy').format(toDate!),
      searchQuery: searchString,
      filter: status,
    );
    if (result != null) {
      salesList.clear();
      bool _complete = result["loading"];
      salesList = result["data"] ?? [];

      isLoading(_complete);
    }
    update();
  }

  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();

  @override
  void onInit() async {
    fromDateController.text = DateFormat('dd MMM yyyy')
        .format(DateTime.now().subtract(Duration(days: 7)));
    toDateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
    fromDate = DateTime.now().subtract(Duration(days: 7));
    toDate = DateTime.now();

    await getSalesData().then((value) {
      handleFilter();
      update();
    });

    super.onInit();
  }
}
