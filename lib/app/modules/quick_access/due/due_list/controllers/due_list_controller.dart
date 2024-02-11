import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/due_list/due_list_model.dart';
import '../../../../../data/business/due_list/due_invoice_model.dart'
    as dueInvModel;
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../model/due_model.dart';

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
  // final PagingController<int, DueData> pagingController =
  //     PagingController(firstPageKey: 1);
  // bool _isLastPage = false;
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
    final newItems = await getDueList();

    // if (_isLastPage) {
    //   pagingController.appendLastPage(newItems);
    // } else {
    //   final nextPageKey = pageKey + 1;
    //   pagingController.appendPage(newItems, nextPageKey);
    // }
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
          dueParty.purchase?.forEach(
            (_purchaseDue) => _tempDueData.add(
              DueData(
                party: dueParty,
                invoiceID: _purchaseDue.id,
                invoiceNumber: _purchaseDue.purchaseInvoice,
                invoiceDate: _purchaseDue.purchaseDate,
                invoiceGrandTotal: _purchaseDue.grandTotal ?? 0,
                invoiceTotalDue: _purchaseDue.dueAmount ?? 0,
                invoicePaidAmount: _purchaseDue.paidAmount,
                totalDuePaidAmount: (_purchaseDue.dueAmount ?? 0) -
                    (_purchaseDue.payableDueAmount ?? 0),
                currentDueAmount: _purchaseDue.payableDueAmount ?? 0,
                dueType: DueType.PURCHASE,
                history: (_purchaseDue.duePayments ?? []),
              ),
            ),
          );
        } else {
          dueParty.sales?.forEach(
            (_salesDue) => _tempDueData.add(
              DueData(
                party: dueParty,
                invoiceID: _salesDue.id,
                invoiceNumber: _salesDue.invoice,
                invoiceDate: _salesDue.saleDate,
                invoiceGrandTotal: _salesDue.grandTotal ?? 0,
                invoiceTotalDue: _salesDue.dueAmount ?? 0,
                invoicePaidAmount: _salesDue.paidAmount,
                totalDuePaidAmount: (_salesDue.dueAmount ?? 0) -
                    (_salesDue.payableDueAmount ?? 0),
                currentDueAmount: _salesDue.payableDueAmount ?? 0,
                dueType: _salesDue.paymentTypeId == 5
                    ? DueType.INSTALLMENT
                    : DueType.SALES,
                history: (_salesDue.dueCollects ?? []),
              ),
            ),
          );
        }
      },
    );
    // Sorting _tempDueData based on invoiceDate in descending order
    // _tempDueData.sort((a, b) => b.invoiceDate!.compareTo(a.invoiceDate!));
    return _tempDueData;
  }

  //-----------Amount Calculation-----------//
  num salesDue = 0;
  num purchaseDue = 0;
  //-----------Amount Calculation-----------//

  dueInvModel.DueInvoice? getInvData(int index, DueData? baseData) {
    if (baseData == null) return null;

    var _dueInv = baseData.history?[index];

    var _partyInfo = baseData.party;

    dueInvModel.DueInvoice _invData = dueInvModel.DueInvoice(
      purchase: baseData.dueType == DueType.PURCHASE
          ? dueInvModel.Purchase(
              partyId: _partyInfo?.id,
              party: dueInvModel.Party(
                id: _partyInfo?.id,
                name: _partyInfo?.name,
                phone: _partyInfo?.phone,
              ),
            )
          : null,
      sale: baseData.dueType == DueType.SALES
          ? dueInvModel.Sale(
              partyId: _partyInfo?.id,
              party: dueInvModel.Party(
                id: _partyInfo?.id,
                name: _partyInfo?.name,
                phone: _partyInfo?.phone,
              ),
            )
          : null,
      invoice: _dueInv?.invoice,
      invoiceID: _dueInv?.id?.toString(),
      amount: _dueInv?.amount.toString(),
      paymentType: dueInvModel.PaymentType(
        id: _dueInv?.paymentTypeId,
        name: _dueInv?.paymentType?.name,
      ),
      collectDate: _dueInv?.collectDate,
      note: _dueInv?.note,
    );

    return _invData;
  }

  @override
  void onInit() async {
    await getDueList();
    // pagingController.addPageRequestListener(
    //   (pageKey) => pagination(pageKey: pageKey),
    // );
    super.onInit();
  }
}
