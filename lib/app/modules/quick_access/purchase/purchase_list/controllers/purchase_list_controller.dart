import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:invoice_generator/invoice_generator.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/due_list/due_list_model.dart' as dlm
    show DueParty, BalanceInfo;
import '../../../../../data/products/purchase/purchase_list_model.dart' as plm;
import '../../../../../data/products/purchase/purchase_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/generate_pdf.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../due/model/due_model.dart' as dm;

class PurchaseListController extends GetxController
    with GetTickerProviderStateMixin {
  final businessSettings = Get.find<BusinessSettingsRepository>();

  final purchaseRepo = PurchaseRepoSingleton.instance;

  final userInfo = UserInfoRepoSingleton.instance.userInfo;

  //------------Purchase List Filter Properties------------//
  late final TextEditingController searchController = TextEditingController();
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());

  String? selectedPurchaseType;

  Map<String, dynamic> filters = <String, dynamic>{
    LangKeys.allPurchase.tr: null,
    LangKeys.paidPurchase.tr: 'Paid',
    LangKeys.duePurchase.tr: 'Due',
    LangKeys.returnPurchase.tr: 'Return',
  };
  //------------Purchase List Filter Properties------------//

  //------------Purchase List Pagination Properties------------//
  final PagingController<int, plm.PurchaseData> pagingController =
      PagingController(firstPageKey: 1);
  bool _isLastPage = false;

  Future<List<plm.PurchaseData>> getPurchaseList(
    int pageKey, {
    bool isReport = false,
  }) async {
    plm.PurchaseListModel? _data;
    try {
      final result = await purchaseRepo.searchPurchaseList(
        nextPage: pageKey.toString(),
        searchQuery: searchController.text,
        fromDate: fromDate,
        toDate: toDate,
        filter: selectedPurchaseType,
        isReport: isReport,
      );

      if (result != null) {
        _data = result['data'] as plm.PurchaseListModel;
        _isLastPage = _data.data?.pagination?.currentPage ==
            _data.data?.pagination?.lastPage;

        return _data.data?.pagination?.purchaseList ?? [];
      }
    } catch (error) {
      print('Error fetching purchase list: $error');
    } finally {
      calculateOverview(_data);
    }

    return [];
  }

  Future<void> pagination({required int pageKey}) async {
    try {
      final newItems = await getPurchaseList(pageKey);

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
  //------------Purchase List Pagination Properties------------//

  RxNum totalPurchase = RxNum(0);
  RxNum totalDue = RxNum(0);
  void calculateOverview(plm.PurchaseListModel? purchaseListModel) {
    totalPurchase(0);
    totalDue(0);
    if (purchaseListModel == null) return;
    totalPurchase(
        purchaseListModel.data?.purchaseFilterTotal?.first.purchaseTotal ?? 0);

    totalDue(
        purchaseListModel.data?.purchaseFilterTotal?.first.purchaseDue ?? 0);
  }

  @override
  void onInit() async {
    pagingController.addPageRequestListener(
      (pageKey) => pagination(pageKey: pageKey),
    );
    super.onInit();
  }

  Future<String?> handleGeneratingInvoice(plm.PurchaseData purchaseData) async {
    String? _path;
    await Get.showOverlay(
      asyncFunction: () async {
        _path = await InvoicePDFGenerator.generateInvoicePDF(
          invoiceModel: imh.convertToInvoiceModel(
            userInfo!,
            purchaseData: purchaseData,
          ),
          settingsModel: businessSettings.invoicePrintSettingsModel(),
        );
      },
      loadingWidget: AcnooLoadingWidget(),
    );

    return _path;
  }

  void handleDueCollection(plm.PurchaseData? purchaseData) {
    if (purchaseData == null) return;

    final _dueData = dm.DueData(
      party: dlm.DueParty(
        id: purchaseData.party?.id,
        name: purchaseData.party?.name,
        balance: purchaseData.party?.balance,
        balanceInfo: dlm.BalanceInfo.fromJson(
          purchaseData.party?.balanceInfo?.toJson() ?? {},
        ),
      ),
      currentDueAmount: purchaseData.payableDueAmount,
      // history: purchaseData.
      //     ?.map((e) => dlm.DueCollect.fromJson(e.toJson()))
      //     .toList(),
      invoiceDate: purchaseData.purchaseDate,
      invoiceGrandTotal: purchaseData.grandTotal,
      invoiceID: purchaseData.id,
      invoiceNumber:
          (purchaseData.invoice != null && purchaseData.prefix != null)
              ? '${purchaseData.prefix}${purchaseData.invoice}'
              : null,
      invoicePaidAmount: purchaseData.paidAmount,
      invoiceTotalDue: purchaseData.dueAmount,
      // totalDuePaidAmount: purchaseData.,
      dueType: dm.DueType.PURCHASE,
    );

    Get.toNamed('/due-collection', arguments: {
      'singleCollect': true,
      'dueData': _dueData,
    });
  }

  Future<void> getPdfPurchaseReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generatePurchaseReport(
        await getPurchaseList(1, isReport: true),
        fromDate: fromDate,
        toDate: toDate,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGenerateReportPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.purchaseReport.tr);
  }

  Future<void> getPdfPurchaseReport() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async => await generatePurchaseReportPdf(
        purchaseReport: await getPurchaseList(1, isReport: true),
        fromDate: fromDate ?? DateTime.now().toString().substring(0, 10),
        toDate: toDate ?? DateTime.now().toString().substring(0, 10),
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGenerateReportPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.purchaseReport.tr);
  }
}
