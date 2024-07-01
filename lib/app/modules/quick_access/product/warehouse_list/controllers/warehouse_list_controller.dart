import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:invoice_generator/invoice_generator.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../../../services/document_generator/excel_report_generator.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/warehouse/stock_transfer_list_model.dart'
    as stlm;
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/generate_pdf.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class WarehouseListController extends GetxController
    with GetTickerProviderStateMixin {
  final warehouseRepo = WarehouseRepository.getInstance();
  final _productRepo = ProductRepoSingleton.instance;
  final businessSettings = Get.find<BusinessSettingsRepository>();
  final _userInfo = UserInfoRepoSingleton.instance.userInfo;

  RxBool isLoading = false.obs;
  Future<void> getWarehouse() async {
    isLoading(true);
    await warehouseRepo.getWarehouseList();
  }

  Future<void> deleteWarehouse(int? warehouseId, {int close = 1}) async {
    if (warehouseId == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await warehouseRepo.deleteWarehouse(
        warehouseId,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.someThingWentWrongPleaseTryAgain.tr,
      );
    }

    int _statusCode = _result['statusCode'];
    if (_statusCode >= 200 && _statusCode <= 299) {
      await warehouseRepo.getWarehouseList(reload: true);
      return Get.close(close);
    } else {
      Get.close(close);
      return showScaffoldToast(
        context: Get.context!,
        message: _result['message']?.toString() ?? LangKeys.unKnowError.tr,
      );
    }
  }

  late TabController tabController;

  RxBool foundWarehouse = RxBool(false);
  final TextEditingController warehouseSearchController =
      TextEditingController();

  //----------------------------Stock Transfer----------------------------//
  final PagingController<int, stlm.StockTransfer> stockTransferPaging =
      PagingController(firstPageKey: 1);
  late final stockTransferSearchController = TextEditingController();

  Future<void> fetchStockTransferData(int pageKey) async {
    stlm.StockTransferListModel? _data;
    try {
      _data = await warehouseRepo.getStockTransferList(
        nextPage: pageKey.toString(),
        searchQuery: stockTransferSearchController.text,
      );

      if (_data != null) {
        final _newItems = _data.data?.pagination?.stockTransfers ?? [];
        final _isLastPage = _data.data?.pagination?.lastPage ==
            _data.data?.pagination?.currentPage;

        if (_isLastPage) {
          stockTransferPaging.appendLastPage(_newItems);
        } else {
          final nextPageKey = pageKey + 1;
          stockTransferPaging.appendPage(_newItems, nextPageKey);
        }
      }
    } catch (error) {
      stockTransferPaging.error = error;
    }
  }

  Future<void> deleteStockTransfer(int? transferId, {int close = 1}) async {
    if (transferId == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await warehouseRepo.deleteStockTransfer(
        transferId,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.someThingWentWrongPleaseTryAgain.tr,
      );
    }

    int _statusCode = _result['statusCode'];
    if (_statusCode >= 200 && _statusCode <= 299) {
      await _updateDependency();
      return Get.close(close);
    } else {
      Get.close(close);
      return showScaffoldToast(
        context: Get.context!,
        message: _result['message']?.toString() ?? 'Unknown error.',
      );
    }
  }
  //----------------------------Stock Transfer----------------------------//

  Future<void> _updateDependency() async {
    await Future.wait([
      Future.sync(() => stockTransferPaging.refresh()),
      _productRepo.updateProductList(),
      warehouseRepo.getWarehouseList(reload: true),
    ]);
  }

  @override
  void onInit() async {
    tabController = TabController(length: 2, vsync: this)..addListener(update);

    await getWarehouse().then((_) => isLoading(false)).then((_) => update());
    stockTransferPaging.addPageRequestListener(
      (pageKey) => fetchStockTransferData(pageKey),
    );
    super.onInit();
  }

  Future<void> getPdfWarehouseReport() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async => await generateWarehouseListPdf(
        warehouseList: warehouseRepo.warehouseList,
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );
    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGenerateReportPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.wareHouseReports.tr);
  }

  Future<void> getWarehouseReportExcel() async {
    final _data = await Get.showOverlay(
      asyncFunction: () async =>
          await AcnooExcelReportGenerator.generateWarehouseReport(
        warehouseRepo.warehouseList,
      ),
      loadingWidget: const AcnooLoadingWidget(),
    );

    if (_data == null) {
      return showScaffoldToast(
        context: Get.context!,
        message: LangKeys.unableToGenerateReportPleaseTryAgain.tr,
      );
    }
    await Share.shareXFiles([XFile(_data)], text: LangKeys.wareHouseReports.tr);
  }

  Future<String?> handleGeneratingInvoice(stlm.StockTransfer transfer) async {
    final _path = await Get.showOverlay(
      asyncFunction: () async =>
          await InvoicePDFGenerator.generateStockTransferInvoice(
        invoiceModel: imh.convertTransferInvoiceModel(
          _userInfo!,
          transferData: transfer,
        ),
        settingsModel: businessSettings.invoicePrintSettingsModel(),
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    return _path;
  }
}
