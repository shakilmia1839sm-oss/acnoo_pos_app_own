import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../../data/business/due_list/due_list_model.dart';
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/generate_pdf.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../quick_access/due/model/due_model.dart';

class DueListReportController extends GetxController {
  final dueListRepo = DueListRepoSingleton.instance;

  //------------Sales List Filter Properties------------//
  late final searchController = TextEditingController();
  String? fromDate;
  String? toDate;
  String? selectedFilter;
  //Filter By Frequency
  Map<String, dynamic> filters = <String, dynamic>{
    LangKeys.allParties.tr: null,
    LangKeys.supplier.tr: "1",
    LangKeys.dealer.tr: "2",
    LangKeys.retailer.tr: "3",
    LangKeys.wholeSeller.tr: "4",
  };
  //------------Sales List Filter Properties------------//

  //------------Sales List Pagination Properties------------//
  num salesDue = 0;
  num purchaseDue = 0;
/*  final PagingController<int, DueData> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false; */
  RxBool isLoading = false.obs;
  List<DueParty> duePartyList = [];

  Future<void> getDueList() async {
    DueListModel? _data;
    purchaseDue = 0;
    salesDue = 0;
    try {
      isLoading(true);
      duePartyList.clear();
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

        var _dueParties = _data.data?.dueParties;

        purchaseDue = _data.data?.purchaseDue ?? 0;
        salesDue = _data.data?.saleDue ?? 0;
        isLoading(false);
        duePartyList = _dueParties ?? [];
        update();
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    }
    isLoading(false);

    update();
  }
  //------------Sales List Pagination Properties------------//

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
                      ? "${_purchaseDue.prefix}-${_purchaseDue.invoice}"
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
                      ? "${_salesDue.prefix}-${_salesDue.invoice}"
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

  Future<void> getPdfDueListReport() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async => await generateDueReportPdf(
        dueList: duePartyList,
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10),
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );
    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.dueReport.tr);
  }

  Future<void> getDueListReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateDueListReport(
        duePartyList,
        fromDate: fromDate,
        toDate: toDate,
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGeneratePdfPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.profitAndLossReports.tr);
  }

  @override
  void onInit() async {
    await getDueList();
    super.onInit();
  }
}
