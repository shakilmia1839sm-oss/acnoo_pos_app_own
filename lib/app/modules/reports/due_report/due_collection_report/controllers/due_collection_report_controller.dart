import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../../data/business/due_list/due_collection_list_model.dart'
    as dclm;
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/generate_pdf.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class DueCollectionReportController extends GetxController {
  //------------API Repos------------//
  final dueListRepo = DueListRepoSingleton.instance;
  //------------API Repos------------//

  //------------Sales List Filter Properties------------//
  late final searchController = TextEditingController();
  String? fromDate;
  String? toDate;
  String? selectedFilter;

  //Filter By Frequencyssss
  Map<String, dynamic> filters = <String, dynamic>{
    LangKeys.allParties.tr: null,
    LangKeys.supplier.tr: "1",
    LangKeys.dealer.tr: "2",
    LangKeys.retailer.tr: "3",
    LangKeys.wholeSeller.tr: "4",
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
        _data = result['data'] as dclm.DueCollectionReportModel?;

        purchaseDue = _data?.data?.totalDuePayment ?? 0;
        salesDue = _data?.data?.totalDueCollect ?? 0;
        isLoading(false);
        dueCollectionList = _data?.data?.data ?? [];

        update();
      }
    } catch (error) {
      print('Error fetching sales list: $error');
    }
    isLoading(false);

    update();
  }

  Future<String?> getPdfDueCollectionReport({
    required List<dclm.TransactionInvoice> reportList,
  }) async {
    final _path = await Get.showOverlay(
      asyncFunction: () async => await generateDueCollectionReportPdf(
        dueCollectionList: reportList,
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10),
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );
    return _path;
  }

  Future<void> getDueCollectionReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateDueCollectionReport(
        dueCollectionList,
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
    fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
    await getDueCollectionList();
    super.onInit();
  }
}
