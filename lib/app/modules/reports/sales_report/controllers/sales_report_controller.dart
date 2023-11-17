import 'package:electronics_pos/app/data/business/sales/sale/sales_list_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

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

  Future<void> handleFilter({
    String? searchString,
    DateTime? fromDate,
    DateTime? toDate,
    String? status,
  }) async {
    isLoading(true);
    Map<String, dynamic>? result = await salesRepo.searchSalesList(
      fromDate:
          fromDate == null ? null : DateFormat('dd/MM/yyyy').format(fromDate),
      toDate: toDate == null ? null : DateFormat('dd/MM/yyyy').format(toDate),
      searchQuery: searchString,
      filter: status,
    );
    if (result != null) {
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
        .format(DateTime.now().subtract(Duration(days: 1)));

    toDateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());

    await getSalesData().then((value) {
      salesList = salesRepo.salesList?.data?.sale?.data ?? [];
      update();
    });

    super.onInit();
  }
}
