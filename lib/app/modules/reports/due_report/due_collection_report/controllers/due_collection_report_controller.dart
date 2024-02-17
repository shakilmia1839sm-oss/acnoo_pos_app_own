import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../data/business/due_list/due_collection_list_model.dart'
    as dclm;
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../../../../widgets/generate_pdf.dart';

class DueCollectionReportController extends GetxController {
  //------------API Repos------------//
  final dueListRepo = DueListRepoSingleton.instance;
  //------------API Repos------------//

  //------------Sales List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  String? fromDate;
  String? toDate;
  String? selectedFilter;

  //Filter By Frequency
  Map<String, dynamic> filters = <String, dynamic>{
    "All Parties": null,
    "Supplier": "1",
    "Dealer": "2",
    "Retailer": "3",
    "Wholesaler": "4",
  };
  //------------Sales List Filter Properties------------//

  RxBool isLoading = false.obs;
  List<dclm.TransactionInvoice> dueCollectionList = [];
  num salesDue = 0;
  num purchaseDue = 0;
  Future<void> getDueCollectionList() async {
    dclm.DueCollectionReportModel? _data;
    purchaseDue = 0;
    salesDue = 0;
    try {
      isLoading(true);
      dueCollectionList.clear();
      final result = await dueListRepo.searchDueCollectionList(
        // nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedFilter,
      );

      if (result != null) {
        _data = result['data'] as dclm.DueCollectionReportModel;

        // _isLastPage =
        // _data.data?.dueList?.currentPage == _data.data?.dueList?.lastPage;
        // var _dueList = _makeDueList(_data.data?.dueList ?? []);

        purchaseDue = _data.data?.totalDuePayment ?? 0;
        salesDue = _data.data?.totalDueCollect ?? 0;
        isLoading(false);
        dueCollectionList = _data.data?.data ?? [];

        update();
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    }
    isLoading(false);

    update();
  }

  void getPdfDueCollectionReport({
    bool generateDetails = true,
    required List<dclm.TransactionInvoice> reportList,
  }) async {
    // List<List<String>> salesReport = [
    //   ['S.L', 'Date', 'Invoice', 'Name', 'Total', 'Paid', 'Due', 'Status']
    // ];
    // // List<String> tableHeader = [
    // //   'S.L', 'Name', 'Category', 'Sale Price', 'Purchase Price', 'Stock Value', 'Stock', 'Status'
    // // ];
    // for (int i = 0; i < salesList.length; i++) {
    //   salesReport.add([
    //     i.toString(),
    //     salesList[i].saleDate!,
    //     salesList[i].invoice!,
    //     salesList[i].party?.name ?? "N/A",
    //     salesList[i].grandTotal.toString(),
    //     salesList[i].paidAmount.toString(),
    //     salesList[i].dueAmount.toString(),
    //     salesList[i].dueAmount!.toDouble() <= 0 ? "Paid" : "Due",
    //   ]);
    // }
    var data = await generateDueCollectionReportPdf(
        dueCollectionList: reportList,
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10));
    await Share.shareXFiles([XFile(data)], text: 'Due Collection Report');
  }

  @override
  void onInit() async {
    await getDueCollectionList();
    super.onInit();
  }
}
