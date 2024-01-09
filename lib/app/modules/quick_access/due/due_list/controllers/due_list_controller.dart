import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/due_list/due_list_model.dart';
import '../../../../../data/business/due_list/due_list_repo.dart';

class DueListController extends GetxController {
  final dueListRepo = DueListRepoSingleton.instance;

  //------------Sales List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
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
  final PagingController<int, DueData> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false;

  Future<List<DueData>> getSalesList(int pageKey) async {
    DueListModel? _data;
    purchaseDue = 0;
    salesDue = 0;
    try {
      final result = await dueListRepo.searchDueList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedFilter,
      );

      if (result != null) {
        _data = result['data'] as DueListModel;

        _isLastPage =
            _data.data?.dueList?.currentPage == _data.data?.dueList?.lastPage;
        var _dueList = _makeDueList(_data.data?.dueList?.data ?? []);

        purchaseDue = _data.data?.purchaseDue ?? 0;
        salesDue = _data.data?.saleDue ?? 0;
        update();
        return _dueList;
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    }

    update();
    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    // try {
    final newItems = await getSalesList(pageKey);

    if (_isLastPage) {
      pagingController.appendLastPage(newItems);
    } else {
      final nextPageKey = pageKey + 1;
      pagingController.appendPage(newItems, nextPageKey);
    }
    // } catch (error) {
    //   pagingController.error = error;
    // }
  }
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
                partyName: dueParty.name,
                partyID: dueParty.id!,
                // TODO:Add Party Balance from api
                partyBalance: 0,
                invoiceID: purchaseDue.purchaseInvoice,
                invoiceDate: purchaseDue.purchaseDate,
                totalAmount: purchaseDue.grandTotal ?? 0,
                paidAmount: purchaseDue.paidAmount ?? 0,
                dueAmount: purchaseDue.dueAmount ?? 0,
                dueType: DueType.PURCHASE,

                // TODO: Fix this Later
                history: [],
              ),
            );
          });
        } else {
          dueParty.sales?.forEach((salesDue) {
            _tempDueData.add(
              DueData(
                partyName: dueParty.name,
                partyID: dueParty.id!,
                // TODO:Add Party Balance from api
                partyBalance: 0,
                invoiceID: salesDue.invoice,
                invoiceDate: salesDue.saleDate,
                totalAmount: salesDue.grandTotal ?? 0,
                paidAmount: salesDue.paidAmount ?? 0,
                dueAmount: salesDue.payableDueAmount ?? 0,
                dueType: salesDue.paymentTypeId == 5
                    ? DueType.INSTALLMENT
                    : DueType.SALES,
                history: salesDue.dueCollects ?? [],
              ),
            );
          });
        }
      },
    );

    return _tempDueData;
  }

  //-----------Amount Calculation-----------//
  num salesDue = 0;
  num purchaseDue = 0;
  //-----------Amount Calculation-----------//

  @override
  void onInit() {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    super.onInit();
  }
}

class DueData {
  final String? partyName;
  final int partyID;
  final num partyBalance;
  final String? invoiceID;
  final DateTime? invoiceDate;
  final num totalAmount;
  final num paidAmount;
  final num dueAmount;
  final List<DueCollect> history;
  final DueType dueType;
  DueData({
    this.partyName,
    required this.partyID,
    required this.partyBalance,
    this.invoiceID,
    this.invoiceDate,
    required this.totalAmount,
    required this.paidAmount,
    required this.dueAmount,
    required this.history,
    required this.dueType,
  });
}

enum DueType { SALES, PURCHASE, INSTALLMENT }
