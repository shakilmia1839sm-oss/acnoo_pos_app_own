import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:invoice_generator/invoice_generator.dart';
import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/sales/sale/return_sales_model.dart' as rsm;
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/products/purchase/purchase_repo.dart';
import '../../../../../data/products/purchase/purchase_return_list_model.dart'
    as prlm;
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class ReturnListController extends GetxController
    with GetTickerProviderStateMixin {
  //-------------------Repository-------------------//
  final salesRepo = SalesRepoSingleton.instance;
  final purchaseRepo = PurchaseRepoSingleton.instance;
  final userInfo = UserInfoRepoSingleton.instance.userInfo;
  final businessSettings = Get.find<BusinessSettingsRepository>();
  //-------------------Repository-------------------//

  late TabController tabController;

  //------------Sales Return List Filter Properties------------//
  late final saleSearchController = TextEditingController();
  late final purchaseSearchController = TextEditingController();
  String? fromDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  String? toDate = DateFormat('dd/MM/yyyy').format(DateTime.now());
  //------------Sales Return List Filter Properties------------//

  //------------Sales Return List Pagination Properties------------//
  RxNum totalSalesReturn = RxNum(0);
  RxNum totalPurchaseReturn = RxNum(0);
  final PagingController<int, rsm.SaleReturnData> returnSalesPaging =
      PagingController(firstPageKey: 1);
  final PagingController<int, prlm.PurchaseReturn> returnPurchasePaging =
      PagingController(firstPageKey: 1);

  Future<void> fetchSalesReturnData(int pageKey) async {
    rsm.SalesReturnListModel? _data;
    try {
      _data = await salesRepo.getReturnSaleList(
        nextPage: pageKey.toString(),
        searchQuery: saleSearchController.text,
        fromDate: fromDate,
        toDate: toDate,
        // filter: selectedFilter,
      );

      if (_data != null) {
        final _newItems = _data.data?.pagination?.saleReturnList ?? [];
        final _isLastPage = _data.data?.pagination?.lastPage ==
            _data.data?.pagination?.currentPage;

        if (_isLastPage) {
          returnSalesPaging.appendLastPage(_newItems);
        } else {
          final nextPageKey = pageKey + 1;
          returnSalesPaging.appendPage(_newItems, nextPageKey);
        }

        _calculateOverview(saleReturnListModel: _data);
      }
    } catch (error) {
      returnSalesPaging.error = error;
    }
  }

  Future<void> fetchPurchaseReturnData(int pageKey) async {
    prlm.PurchaseReturnListModel? _data;
    try {
      _data = await purchaseRepo.getReturnPurchaseList(
        nextPage: pageKey.toString(),
        searchQuery: purchaseSearchController.text,
        fromDate: fromDate,
        toDate: toDate,
        // filter: selectedFilter,
      );

      if (_data != null) {
        final _newItems = _data.data?.pagination?.purchaseReturnList ?? [];
        final _isLastPage = _data.data?.pagination?.lastPage ==
            _data.data?.pagination?.currentPage;

        if (_isLastPage) {
          returnPurchasePaging.appendLastPage(_newItems);
        } else {
          final nextPageKey = pageKey + 1;
          returnPurchasePaging.appendPage(_newItems, nextPageKey);
        }

        _calculateOverview(purchaseReturnListModel: _data);
      }
    } catch (error) {
      returnPurchasePaging.error = error;
    }
  }

  void _calculateOverview({
    rsm.SalesReturnListModel? saleReturnListModel,
    prlm.PurchaseReturnListModel? purchaseReturnListModel,
  }) {
    // totalSalesReturn(0);
    // totalPurchaseReturn(0);
    // if (saleReturnListModel == null || purchaseReturnListModel == null) return;
    if (saleReturnListModel != null) {
      totalSalesReturn(saleReturnListModel.data?.totalGrandTotal ?? 0);
    }

    if (purchaseReturnListModel != null) {
      totalPurchaseReturn(purchaseReturnListModel.data?.totalGrandTotal ?? 0);
    }
  }
  //------------Sales Return List Pagination Properties------------//

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
    returnSalesPaging.addPageRequestListener(
      (pageKey) => fetchSalesReturnData(pageKey),
    );
    returnPurchasePaging.addPageRequestListener(
      (pageKey) => fetchPurchaseReturnData(pageKey),
    );
    super.onInit();
  }

  Future<String?> handleGeneratingPurchaseReturnInvoice(
    prlm.PurchaseReturn purchaseReturn,
  ) async {
    String? _path;
    await Get.showOverlay(
      asyncFunction: () async {
        _path = await InvoicePDFGenerator.generateInvoicePDF(
          invoiceModel: imh.convertToInvoiceModel(
            userInfo!,
            purchaseReturn: purchaseReturn,
          ),
          settingsModel: businessSettings.invoicePrintSettingsModel(),
        );
      },
      loadingWidget: AcnooLoadingWidget(),
    );

    return _path;
  }

  Future<String?> handleGeneratingSaleReturnInvoice(
    rsm.SaleReturnData saleReturn,
  ) async {
    final _path = await Get.showOverlay(
      asyncFunction: () async {
        return await InvoicePDFGenerator.generateInvoicePDF(
          invoiceModel: imh.convertToInvoiceModel(
            userInfo!,
            saleReturn: saleReturn,
          ),
          settingsModel: businessSettings.invoicePrintSettingsModel(),
        );
      },
      loadingWidget: AcnooLoadingWidget(),
    );

    return _path;
  }
}
