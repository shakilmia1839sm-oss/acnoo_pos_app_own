import 'package:electronics_pos/app/widgets/generate_pdf.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../data/business/due_list/due_list_model.dart';
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../../../quick_access/due/model/due_model.dart';

class DueListReportController extends GetxController {
  final dueListRepo = DueListRepoSingleton.instance;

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

  //------------Sales List Pagination Properties------------//
  num salesDue = 0;
  num purchaseDue = 0;
/*  final PagingController<int, DueData> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false; */
  RxBool isLoading = false.obs;
  List<DueData> dueList = [];

  Future<void> getDueList() async {
    DueListModel? _data;
    purchaseDue = 0;
    salesDue = 0;
    try {
      isLoading(true);
      dueList.clear();
      final result = await dueListRepo.searchDueList(
        // nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        // fromDate: fromDate,
        // toDate: toDate,
        filter: selectedFilter,
      );

      if (result != null) {
        _data = result['data'] as DueListModel;

        // _isLastPage =
        //     _data.data?.dueList?.currentPage == _data.data?.dueList?.lastPage;
        var _dueList = _makeDueList(_data.data?.dueList ?? []);

        purchaseDue = _data.data?.purchaseDue ?? 0;
        salesDue = _data.data?.saleDue ?? 0;
        isLoading(false);
        dueList = _dueList;
        update();
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    }
    isLoading(false);

    update();
  }

  /* Future<void> pagination({required int pageKey}) async {
    // try {
    final newItems = await getDueList(pageKey);

    if (_isLastPage) {
      pagingController.appendLastPage(newItems);
    } else {
      final nextPageKey = pageKey + 1;
      pagingController.appendPage(newItems, nextPageKey);
    }
    // } catch (error) {
    //   pagingController.error = error;
    // }
  } */
  //------------Sales List Pagination Properties------------//

  List<DueData> _makeDueList(List<DueParty> dp) {
    if (dp.isEmpty) return [];

    List<DueData> _tempDueData = [];

    dp.forEach(
      (dueParty) {
        // Means Supplier's due
        if (dueParty.partyType == '1') {
          dueParty.purchase?.forEach((purchaseDue) {
            _tempDueData.add(
              DueData(
                party: dueParty,
                invoiceID: purchaseDue.id,
                invoiceNumber: purchaseDue.purchaseInvoice,
                invoiceDate: purchaseDue.purchaseDate,
                totalAmount: purchaseDue.dueAmount ?? 0,
                paidAmount: purchaseDue.paidAmount,
                totalPaidAmount: ((purchaseDue.dueAmount ?? 0) -
                    (purchaseDue.payableDueAmount ?? 0)),
                dueAmount: purchaseDue.payableDueAmount ?? 0,
                dueType: DueType.PURCHASE,
                history: (purchaseDue.duePayments ?? []).reversed.toList(),
              ),
            );
          });
        } else {
          dueParty.sales?.forEach((salesDue) {
            _tempDueData.add(
              DueData(
                party: dueParty,
                invoiceID: salesDue.id,
                invoiceNumber: salesDue.invoice,
                invoiceDate: salesDue.saleDate,
                totalAmount: salesDue.grandTotal ?? 0,
                paidAmount: salesDue.paidAmount,
                totalPaidAmount: ((salesDue.grandTotal ?? 0) -
                    (salesDue.payableDueAmount ?? 0)),
                dueAmount: salesDue.payableDueAmount ?? 0,
                dueType: salesDue.paymentTypeId == 5
                    ? DueType.INSTALLMENT
                    : DueType.SALES,
                history: (salesDue.dueCollects ?? []).reversed.toList(),
              ),
            );
          });
        }
      },
    );
    // Sorting _tempDueData based on invoiceDate in descending order
    _tempDueData.sort((a, b) => b.invoiceDate!.compareTo(a.invoiceDate!));
    return _tempDueData;
  }

  getPdfDueListReport() async {
    /* List<List<String>> purchaseReport = [
      ['S.L', 'Date', 'Invoice', 'Name', 'Total', 'Paid', 'Due', 'Status']
    ];
    // List<String> tableHeader = [
    //   'S.L', 'Name', 'Category', 'Sale Price', 'Purchase Price', 'Stock Value', 'Stock', 'Status'
    // ];
    for (int i = 0; i < purchaseLists.length; i++) {
      purchaseReport.add([
        i.toString(),
        purchaseLists[i].purchaseDate!.toString(),
        purchaseLists[i].invoice!,
        purchaseLists[i].party?.name ?? "N/A",
        purchaseLists[i].grandTotal.toString(),
        purchaseLists[i].paidAmount.toString(),
        purchaseLists[i].dueAmount.toString(),
        purchaseLists[i].dueAmount!.toDouble() <= 0 ? "Paid" : "Due",
      ]);
    } */
    var data = await generateDueReportPdf(
        dueList: dueList,
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10));
    await Share.shareXFiles([XFile(data)], text: 'Due Report');
  }

  @override
  void onInit() async {
    /* pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    ); */
    await getDueList();
    super.onInit();
  }
}
