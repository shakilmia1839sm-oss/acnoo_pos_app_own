import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../widgets/generate_pdf.dart';

class SalesReportController extends GetxController {
  final salesRepo = SalesRepoSingleton.instance;

  RxList<SaleData> salesList = <SaleData>[].obs;

  String? fromDate;
  String? toDate;

  String? selectedSaleType;

  Map<String, dynamic> filters = <String, dynamic>{
    'All Sale': null,
    'Paid Sale': 'Paid',
    'Due Sale': 'Due',
    'Loan Sale': 'Loan',
    'Return Sale': 'Return',
  };

  //------------Sales List Pagination Properties------------//

  final PagingController<int, SaleData> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false;

  Future<List<SaleData>> getSalesList(int pageKey) async {
    try {
      final result = await salesRepo.searchSalesList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedSaleType,
      );

      if (result != null) {
        var _data = result['data'] as SalesListModel;
        _isLastPage =
            _data.data?.sale?.currentPage == _data.data?.sale?.lastPage;
        salesList.addAll(_data.data?.sale?.data ?? []);
        salesList.refresh();
        return _data.data?.sale?.data ?? [];
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    }

    return [];
  }

  getPdfSalesReport() async {
    List<List<String>> salesReport = [
      ['S.L', 'Date', 'Invoice', 'Name', 'Total', 'Paid', 'Due', 'Status']
    ];
    // List<String> tableHeader = [
    //   'S.L', 'Name', 'Category', 'Sale Price', 'Purchase Price', 'Stock Value', 'Stock', 'Status'
    // ];
    for (int i = 0; i < salesList.length; i++) {
      salesReport.add([
        i.toString(),
        salesList[i].saleDate!,
        salesList[i].invoice!,
        salesList[i].party?.name ?? "N/A",
        salesList[i].grandTotal.toString(),
        salesList[i].paidAmount.toString(),
        salesList[i].dueAmount.toString(),
        salesList[i].dueAmount!.toDouble() <= 0 ? "Paid" : "Due",
      ]);
    }
    var data = await generateSalesReportPdf(salesReport: salesReport,fromDate: fromDate ?? DateTime.now().toString().substring(0,10),toDate: toDate ?? DateTime.now().toString().substring(0,10));
    await Share.shareXFiles([XFile(data)], text: 'Sales Report');
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getSalesList(pageKey);

      if (_isLastPage) {
        pagingController.appendLastPage(newItems);
      } else {
        final nextPageKey = pageKey + 1;
        pagingController.appendPage(newItems, nextPageKey);
      }
    } catch (error) {
      pagingController.error = error;
    }
  }

  //------------Sales List Pagination Properties------------//

  late final TextEditingController searchController = TextEditingController();

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    super.onInit();
  }
}
