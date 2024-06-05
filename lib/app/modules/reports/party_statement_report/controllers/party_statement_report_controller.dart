import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../data/business/parties/parties_repo.dart';
import '../../../../data/business/parties/party_ledger_details_model.dart'
    as pldm;

class PartyStatementReportController extends GetxController {
  //-------------------Repository-------------------//
  final partiesRepo = PartiesRepoSingleton.instance;
  //-------------------Repository-------------------//

  //------------Ledger Transaction List Pagination Properties------------//
  int? _partyId = Get.arguments?['partyId'];
  String? partyName = Get.arguments?['partyName'];
  late final searchController = TextEditingController();

  RxNum totalPaid = RxNum(0);
  RxNum totalDue = RxNum(0);
  RxNum closingBalance = RxNum(0);
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());

  final PagingController<int, Map<String, dynamic>> transactionPaging =
      PagingController(firstPageKey: 1);

  Future<void> fetchLedgerDetailsData(int pageKey) async {
    if (_partyId == null) return;

    pldm.PartyLedgerDetailsModel? _data;
    try {
      _data = await partiesRepo.getPartyLedgerDetails(
        partyId: _partyId!,
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
      );

      if (_data != null) {
        final _party = _data.data?.party;
        bool _checkCurrentBalance() {
          if (fromDate == null || _party == null || _party.createdAt == null) {
            return false;
          }

          final _fromDate = DateTime.parse(
            fromDate!.split('/').reversed.toList().join('-'),
          );
          final _partyCretedAt = DateTime.parse(
            _party.createdAt!.toIso8601String().substring(0, 10),
          );

          final _showOpeningBalance = _fromDate.isBefore(_partyCretedAt) ||
              _fromDate.isAtSameMomentAs(_partyCretedAt);

          if (_showOpeningBalance) {
            return true;
          }

          return false;
        }

        final _newItems = [
          // Opening Balance
          if (_data.data?.pagination?.currentPage == 1 &&
              _checkCurrentBalance())
            {
              'isOpeningBalance': true,
              'transactionMode': 'Opening Balance',
              'transactionInvoice': '',
              'transactionDate': _party?.createdAt == null
                  ? "N/A"
                  : DateFormat("dd MMM yyyy").format(_party!.createdAt!),
              'transactionAmount':
                  num.tryParse(_party?.balanceInfo?.openingBalance ?? '0') ?? 0,
              'ledgerBalance':
                  (num.tryParse(_party?.balanceInfo?.openingBalance ?? '0') ??
                          0) *
                      (_party?.balanceInfo?.openingBalanceType == 'Due'
                          ? 1
                          : (-1)),
            },

          // Other transaction
          ...(_data.data?.pagination?.transactions ?? []).map(
            (transaction) {
              final Map<String, dynamic> _items = {};
              _items['transactionMode'] = transaction.transactionableType;
              _items['transactionInvoice'] = (transaction
                              .transactionable?.prefix ==
                          null &&
                      transaction.transactionable?.invoice == null)
                  ? 'N/A'
                  : '${transaction.transactionable!.prefix}${transaction.transactionable!.invoice}';
              _items['transactionDate'] =
                  transaction.transactionableDate == null
                      ? "N/A"
                      : DateFormat("dd MMM yyyy")
                          .format(transaction.transactionableDate!);

              _items['transactionAmount'] =
                  transaction.transactionable?.grandTotal ??
                      transaction.transactionable?.amount ??
                      0;
              _items['ledgerBalance'] =
                  transaction.transactionable?.ledgerBalance ?? 0;

              return _items;
            },
          )
        ];

        final _isLastPage = _data.data?.pagination?.lastPage ==
            _data.data?.pagination?.currentPage;
        if (_isLastPage) {
          transactionPaging.appendLastPage(_newItems);
        } else {
          final nextPageKey = pageKey + 1;
          transactionPaging.appendPage(_newItems, nextPageKey);
        }
      }
      totalPaid(_data?.data?.salePurchasePaid ?? 0);
      totalDue(_data?.data?.currentDue ?? 0);
      closingBalance(_data?.data?.currentBalance ?? 0);
    } catch (error) {
      transactionPaging.error = error;
    }
  }
  //------------Ledger Transaction List Pagination Properties------------//

  @override
  void onInit() {
    transactionPaging.addPageRequestListener(
      (pageKey) => fetchLedgerDetailsData(pageKey),
    );
    super.onInit();
  }
}
