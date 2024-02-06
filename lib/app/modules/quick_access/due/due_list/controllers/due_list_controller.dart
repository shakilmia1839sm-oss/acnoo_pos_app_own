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
