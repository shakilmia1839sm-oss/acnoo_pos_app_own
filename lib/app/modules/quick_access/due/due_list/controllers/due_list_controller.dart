import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/due_list/due_collection_list_model.dart'
    as dclm;
import '../../../../../data/business/due_list/due_invoice_model.dart'
    as dueInvModel;
import '../../../../../data/business/due_list/due_list_model.dart';
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../../../../widgets/generate_pdf.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../model/due_model.dart';

class DueListController extends GetxController {
  final dueListRepo = DueListRepoSingleton.instance;

  //------------Due List Filter Properties------------//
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
  //------------Due List Filter Properties------------//

  //------------Due List Pagination Properties------------//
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
        searchQuery: searchController.text,
        filter: selectedFilter,
      );

      if (result != null) {
        _data = result['data'] as DueListModel;

        var _dueList = _makeDueList(_data.data?.dueParties ?? []);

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
  //------------Due List Pagination Properties------------//

  List<DueData> _makeDueList(List<DueParty> dp) {
    if (dp.isEmpty) return [];

    List<DueData> _tempDueData = [];

    dp.forEach(
      (dueParty) {
        // Means Supplier's due
        if (dueParty.partyType == '1') {
          dueParty.purchase?.forEach(
            (_purchaseDue) {
              final _invoice =
                  (_purchaseDue.prefix != null && _purchaseDue.invoice != null)
                      ? "${_purchaseDue.prefix}--${_purchaseDue.invoice}"
                      : null;

              _tempDueData.add(
                DueData(
                  party: dueParty,
                  invoiceID: _purchaseDue.id,
                  invoiceNumber: _invoice,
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
              );
            },
          );
        } else {
          dueParty.sales?.forEach(
            (_salesDue) {
              final _invoice =
                  (_salesDue.prefix != null && _salesDue.invoice != null)
                      ? "${_salesDue.prefix}--${_salesDue.invoice}"
                      : null;
              _tempDueData.add(
                DueData(
                  party: dueParty,
                  invoiceID: _salesDue.id,
                  invoiceNumber: _invoice,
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
              );
            },
          );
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
          ? dueInvModel.Sale(
              partyId: _partyInfo?.id,
              prefix: baseData.invoiceNumber?.split('--').first,
              invoice: baseData.invoiceNumber?.split('--').last,
            )
          : null,
      sale: baseData.dueType == DueType.SALES
          ? dueInvModel.Sale(
              partyId: _partyInfo?.id,
              prefix: baseData.invoiceNumber?.split('--').first,
              invoice: baseData.invoiceNumber?.split('--').last,
            )
          : null,
      party: dueInvModel.Party(
        id: baseData.party?.id,
        partyType: baseData.party?.partyType,
        name: baseData.party?.name,
        address: baseData.party?.address,
        email: baseData.party?.email,
        phone: baseData.party?.phone,
      ),
      prefix: _dueInv?.prefix,
      invoice: _dueInv?.invoice,
      invoiceID: _dueInv?.id,
      amount: _dueInv?.amount,
      paymentType: dueInvModel.PaymentType(
        id: _dueInv?.paymentTypeId,
        name: _dueInv?.paymentType?.name,
      ),
      collectDate: _dueInv?.collectDate,
      note: _dueInv?.note,
    );

    return _invData;
  }

  Future<String?> getPdfDueCollectionReport({
    bool generateDetails = true,
    required DueData dueData,
  }) async {
    final _dueCollects = dueData.history?.map<dclm.DueCollection>((_) {
      final _invoice =
          _.prefix?.isNotEmpty == true && _.invoice?.isNotEmpty == true
              ? '${_.prefix}${_.invoice}'
              : 'N/A';
      return dclm.DueCollection(
        id: _.id,
        saleId: _.saleId,
        userId: _.userId,
        invoice: _invoice,
        paymentTypeId: _.paymentTypeId,
        amount: _.amount,
        remainingDueAmount: _.remainingDueAmount,
        collectDate: _.collectDate,
        note: _.note,
        bankId: _.bankId,
        transactionid: _.transactionid,
        image: _.image,
        status: _.status,
        createdAt: _.createdAt,
        updatedAt: _.updatedAt,
        deletedAt: _.deletedAt,
        purchaseId: _.purchaseId,
      );
    }).toList();

    final _duePayments = dueData.history?.map<dclm.DueCollection>((_) {
      final _invoice =
          _.prefix?.isNotEmpty == true && _.invoice?.isNotEmpty == true
              ? '${_.prefix}${_.invoice}'
              : 'N/A';
      return dclm.DueCollection(
        id: _.id,
        saleId: _.saleId,
        userId: _.userId,
        invoice: _invoice,
        paymentTypeId: _.paymentTypeId,
        amount: _.amount,
        remainingDueAmount: _.remainingDueAmount,
        collectDate: _.collectDate,
        note: _.note,
        bankId: _.bankId,
        transactionid: _.transactionid,
        image: _.image,
        status: _.status,
        createdAt: _.createdAt,
        updatedAt: _.updatedAt,
        deletedAt: _.deletedAt,
        purchaseId: _.purchaseId,
      );
    }).toList();

    final dclm.TransactionInvoice _data = dclm.TransactionInvoice(
      partyId: dueData.party?.id,
      party: dclm.Party(
        id: dueData.party?.id,
        name: dueData.party?.name,
        email: dueData.party?.email,
        address: dueData.party?.address,
        balance: dueData.party?.balance,
        balanceInfo: dclm.BalanceInfo(
          openingBalance: dueData.party?.balanceInfo?.openingBalance,
          openingBalanceType: dueData.party?.balanceInfo?.openingBalanceType,
        ),
      ),
      invoice: dueData.invoiceNumber?.split('--').join(''),
      grandTotal: dueData.invoiceGrandTotal,
      paidAmount: dueData.invoicePaidAmount,
      dueAmount: dueData.totalDuePaidAmount,
      payableDueAmount: dueData.currentDueAmount,
      saleDate: dueData.dueType == DueType.SALES ? dueData.invoiceDate : null,
      purchaseDate:
          dueData.dueType == DueType.PURCHASE ? dueData.invoiceDate : null,
      dueCollects: dueData.dueType == DueType.SALES ? _dueCollects : [],
      duePayments: dueData.dueType == DueType.PURCHASE ? _duePayments : [],
    );

    final _filePath = Get.showOverlay(
      asyncFunction: () async => await generateDueCollectionReportPdf(
        dueCollectionList: [_data],
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10),
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    return _filePath;
  }

  @override
  void onInit() async {
    await getDueList();
    super.onInit();
  }
}
