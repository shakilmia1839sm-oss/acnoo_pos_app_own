import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/parties/party_ledger_details_model.dart'
    as pldm;
import '../../../../../widgets/generate_pdf.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class LedgerDetailsController extends GetxController {
  //-------------------Repository-------------------//
  final partiesRepo = PartiesRepoSingleton.instance;
  //-------------------Repository-------------------//

  //------------Ledger Transaction List Pagination Properties------------//
  int? _partyId = Get.arguments?['partyId'];
  String? partyName = Get.arguments?['partyName'];
  late final searchController = TextEditingController();

  RxNum totalTransaction = RxNum(0);
  RxNum totalDue = RxNum(0);
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());

  final PagingController<int, pldm.Transaction> transactionPaging =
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
        final _newItems = _data.data?.pagination?.transactions ?? [];
        final _isLastPage = _data.data?.pagination?.lastPage ==
            _data.data?.pagination?.currentPage;

        if (_isLastPage) {
          transactionPaging.appendLastPage(_newItems);
        } else {
          final nextPageKey = pageKey + 1;
          transactionPaging.appendPage(_newItems, nextPageKey);
        }
      }
      totalTransaction(_data?.data?.totalTransaction ?? 0);
      totalDue(_data?.data?.currentDue ?? 0);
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

  Future<String?> getPdfLedgerDetailsReport() async {
    final _path = await Get.showOverlay(
      asyncFunction: () async {
        final _data = await partiesRepo.getPartyLedgerDetails(
          partyId: _partyId!,
          nextPage: 1.toString(),
          searchQuery: searchController.text,
          fromDate: fromDate,
          toDate: toDate,
          isReport: true,
        );
        if (_data == null || _data.data == null) return null;

        return await generateLedgerDetailsPdf(
          ledgerDetails: _data.data!,
          fromDate: fromDate,
          toDate: toDate,
        );
      },
      loadingWidget: const AcnooLoadingWidget(),
    );
    return _path;
  }
}
