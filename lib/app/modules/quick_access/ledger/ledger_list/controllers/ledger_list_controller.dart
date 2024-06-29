import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/parties/party_ledger_list_model.dart'
    as pllm;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/generate_pdf.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class LedgerListController extends GetxController {
  final partiesRepo = PartiesRepoSingleton.instance;

  //------------Ledger List Pagination Properties------------//
  final fromReport = Get.arguments?['fromReport'] ?? false;
  final String? navId = Get.arguments?['id'];
  final String? appbarTitle = Get.arguments?['title'];
  final PagingController<int, pllm.Datum?> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false;
  late final searchController = TextEditingController();
  int? selectedPartyType;

  Future<List<pllm.Datum>> getLedgerList(
    int pageKey, {
    bool isReport = false,
  }) async {
    pllm.PartyLedgerListModel? _data;
    try {
      final result = await partiesRepo.getPartyLedgerList(
        nextPage: pageKey,
        search: searchController.text,
        perPage: 10,
        filter: selectedPartyType,
        isReport: isReport,
      );

      if (result != null) {
        _data = result;
        _isLastPage = _data.data?.lastPage == _data.data?.currentPage;
        return _data.data?.data ?? [];
      }
    } catch (error) {
      pagingController.error = error;
      print('Error fetching ledger list: $error');
    }
    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getLedgerList(pageKey);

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
  //------------Ledger List Pagination Properties------------//

  Future<String?> getPdfLedgerListReport() async {
    final _path = await Get.showOverlay(
      asyncFunction: () async => await generateLedgerReportPdf(
        ledgerList: await getLedgerList(1, isReport: true),
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );
    return _path;
  }

  Future<void> getLedgerListReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateLedgerListReport(
        await getLedgerList(1, isReport: true),
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.ledgerListReport.tr);
  }

  @override
  void onInit() {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    super.onInit();
  }
}
