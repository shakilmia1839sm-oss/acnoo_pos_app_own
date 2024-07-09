import 'package:flutter/widgets.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:invoice_generator/invoice_generator.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../../data/products/capacity/capacities_model.dart' as pdcp;
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/products/colors/colors_model.dart' as pdc;
import '../../../../../data/products/products/products_model.dart' as pdm;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/sizes/sizes_model.dart' as pds;
import '../../../../../data/products/types/types_model.dart' as pdT;
import '../../../../../data/products/warehouse/stock_transfer_list_model.dart'
    as stlm;
import '../../../../../data/products/warehouse/warehouse_model.dart' as wm;
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/products/weight/weights_mode.dart' as pdw;
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../warehouse_list/controllers/warehouse_list_controller.dart';

class StockTransferController extends GetxController {
  //---------------------Repository---------------------//
  final warehouseRepo = WarehouseRepository.getInstance();
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final productRepo = ProductRepoSingleton.instance;
  final _businessSettings = Get.find<BusinessSettingsRepository>();
  //---------------------Repository---------------------//

  //---------------------Form Field Props---------------------//
  final formKey = GlobalKey<FormState>();
  final itemState = GlobalKey<FormFieldState<List<TransactionableProduct>>>();
  late final invoiceController = TextEditingController();
  late final dateController = TextEditingController();

  List<wm.Warehouse> warehouseList = [];
  //---------------------Form Field Props---------------------//

  //---------------------Edit Mode---------------------//
  bool isEditMode = false;
  int? _stockTransferId;
  Future<void> _checkIfEditMode(bool mode) async {
    if (!mode) return;
    final _data = Get.arguments?['editValue'];
    if (_data == null || _data is! stlm.StockTransfer) return;

    //------------Set Invoice Fields------------//
    if (_data.prefix != null && _data.invoice != null) {
      invoiceController.text = "${_data.prefix}${_data.invoice}";
      _stockTransferId = _data.id;
    }
    if (_data.transferDate != null) {
      dateController.text =
          DateFormat('dd/MM/yyyy').format(_data.transferDate!);
    }
    selectedFromWarehouse = _data.fromWarehouseId;
    selectedToWarehouse = _data.toWarehouseId;
    //------------Set Invoice Fields------------//

    //------------Retrieve Transfered Items------------//
    final _transferedItems = _data.stockTransferDetails?.map((item) {
      final _isStandardProduct = item.fromStock?.colorId == null &&
          item.fromStock?.sizeId == null &&
          item.fromStock?.weightId == null &&
          item.fromStock?.capacityId == null &&
          item.fromStock?.typeId == null;

      final _stock = pdm.CustomVariation(
        color: pdc.ProductColor(
          id: item.fromStock?.color?.id,
          name: item.fromStock?.color?.name,
        ),
        size: pds.ProductSize(
            id: item.fromStock?.sizeId, name: item.fromStock?.size?.name),
        weight: pdw.Weight(
            id: item.fromStock?.weightId, name: item.fromStock?.weight?.name),
        capacity: pdcp.Capacity(
            id: item.fromStock?.capacityId,
            name: item.fromStock?.capacity?.name),
        type: pdT.Types(
          id: item.fromStock?.typeId,
          name: item.fromStock?.type?.name,
        ),
        serialNo: item.fromStock?.serialNo,
        freeSerialNo: item.fromStock?.freeSerialNo,
        quantity: item.fromStock?.quantity,
        freeQuantity: item.fromStock?.freeQuantity,
        lowQuantity: item.fromStock?.lowQuantity,
        purchasePrice: item.fromStock?.purchasePrice,
        salePrice: item.fromStock?.salePrice,
        dealerPrice: item.fromStock?.dealerPrice,
        wholesalePrice: item.fromStock?.wholesalePrice,
        discountType: item.fromStock?.discountType,
        discount: item.fromStock?.discount,
      );
      return TransactionableProduct(
        productId: item.productId.toString(),
        variationId: item.fromStock?.id,
        productName: item.fromStock?.product?.name ?? '',
        quantity: item.quantity ?? 0,
        freeQuantity: item.freeQuantity ?? 0,
        purchasePrice: item.fromStock?.purchasePrice ?? 0,
        salePrice: item.fromStock?.salePrice ?? 0,
        unitPrice: item.fromStock?.unitPrice ?? 0,
        wholesalePrice: item.fromStock?.wholesalePrice ?? 0,
        dealerPrice: item.fromStock?.dealerPrice ?? 0,
        productType: _isStandardProduct
            ? TransactionableProductType.STANDARD
            : TransactionableProductType.VARIATION,
        stockCode: item.fromStock?.stockCode,
        productQuantity: (item.fromStock?.quantity ?? 0) + (item.quantity ?? 0),
        productFreeQuantity:
            (item.fromStock?.freeQuantity ?? 0) + (item.freeQuantity ?? 0),
        serialNo: [
          ...(item.fromStock?.serialNo ?? []),
          ...(item.serialNo ?? [])
        ],
        freeSerialNo: [
          ...(item.fromStock?.freeSerialNo ?? []),
          ...(item.freeSerialNo ?? []),
        ],
        selectedSerialNo: item.serialNo,
        selectedfreeSerialNo: item.freeSerialNo,
        variation: [_stock],
        discount: item.fromStock?.discount,
        discountInPercent: item.fromStock?.discountPercent,
        isPercentDiscount:
            item.fromStock?.discountType?.trim().toLowerCase() != 'fixed',
        warehouseId: item.fromStock?.warehouseId,
      );
    }).toList();
    selectedProducts.addAll(_transferedItems ?? []);
    //------------Retrieve Transfered Items------------//
  }
  //---------------------Edit Mode---------------------//

  //---------------------Stock Transfer Field---------------------//
  int? selectedFromWarehouse;
  int? selectedToWarehouse;
  RxList<TransactionableProduct> selectedProducts =
      <TransactionableProduct>[].obs;

  Future<void> handleAddingStockTransfer() async {
    num _totalAmount = selectedProducts.fold<num>(
      0,
      (p, eV) => p + (eV.quantity * eV.purchasePrice),
    );
    num _totalQty = selectedProducts.fold<num>(
      0,
      (p, eV) => p + eV.quantity,
    );
    num _totalFreeQty = selectedProducts.fold<num>(
      0,
      (p, eV) => p + eV.freeQuantity,
    );

    final _result = await Get.showOverlay(
      asyncFunction: () async => await warehouseRepo.addStockTransfer(
        transferDate: dateController.text.addTimeWithDate(
          DateFormat("hh:mm:ss").format(DateTime.now()),
        ),
        fromWarehouse: selectedFromWarehouse,
        toWarehouse: selectedToWarehouse,
        totalAmount: _totalAmount,
        totalQty: _totalQty.toInt(),
        totalFreeQty: _totalFreeQty.toInt(),
        items: selectedProducts,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      final statusCode = _result['statusCode'] as int?;

      if (statusCode != null && statusCode >= 200 && statusCode <= 299) {
        await _updateDependency();
        if (_result['message'] != null) {
          final _invoiceRes = _result['message']?['data'];
          final _invoiceModel = stlm.StockTransfer.fromJson(_invoiceRes);
          final _invoicePath = await handleGeneratingInvoice(_invoiceModel);
          if (_invoicePath != null) {
            Get.offNamed('/invoice-print-setting', arguments: {
              'pdfPath': _invoicePath,
              'invoiceData': _invoiceModel,
            });
            return;
          }
        }
        Get.back(closeOverlays: true, result: true);
        return;
      }
    }

    return showScaffoldToast(
      context: Get.context!,
      message: _result != null
          ? (_result['message']?['message']?.toString() ??
              'Something went wrong, please try again')
          : 'Something went wrong, please try again',
    );
  }

  Future<void> handleEditingStockTransfer() async {
    num _totalAmount = selectedProducts.fold<num>(
      0,
      (p, eV) => p + (eV.quantity * eV.purchasePrice),
    );
    num _totalQty = selectedProducts.fold<num>(
      0,
      (p, eV) => p + eV.quantity,
    );
    num _totalFreeQty = selectedProducts.fold<num>(
      0,
      (p, eV) => p + eV.freeQuantity,
    );

    final _result = await Get.showOverlay(
      asyncFunction: () async => await warehouseRepo.updateStockTransfer(
        transferId: _stockTransferId!,
        transferDate: dateController.text.addTimeWithDate(
          DateFormat("hh:mm:ss").format(DateTime.now()),
        ),
        fromWarehouse: selectedFromWarehouse,
        toWarehouse: selectedToWarehouse,
        totalAmount: _totalAmount,
        totalQty: _totalQty.toInt(),
        totalFreeQty: _totalFreeQty.toInt(),
        items: selectedProducts,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      final statusCode = _result['statusCode'] as int?;

      if (statusCode != null && statusCode >= 200 && statusCode <= 299) {
        await _updateDependency();
        if (_result['message'] != null) {
          final _invoiceRes = _result['message']?['data'];
          final _invoiceModel = stlm.StockTransfer.fromJson(_invoiceRes);
          final _invoicePath = await handleGeneratingInvoice(_invoiceModel);
          if (_invoicePath != null) {
            Get.offNamed('/invoice-print-setting', arguments: {
              'pdfPath': _invoicePath,
              'invoiceData': _invoiceModel,
            });
            return;
          }
        }

        Get.back(closeOverlays: true, result: true);
        return;
      }
    }

    return showScaffoldToast(
      context: Get.context!,
      message: _result != null
          ? (_result['message']?['message']?.toString() ??
              'Something went wrong, please try again')
          : 'Something went wrong, please try again',
    );
  }
  //---------------------Stock Transfer Field---------------------//

  Future<void> _updateDependency() async {
    if (Get.isRegistered<WarehouseListController>()) {
      await Future.sync(
        () => Get.find<WarehouseListController>().stockTransferPaging.refresh(),
      );
    } else {
      await Future.sync(
        () => Get.put<WarehouseListController>(WarehouseListController())
            .stockTransferPaging
            .refresh(),
      );
    }

    await Future.wait([
      productRepo.updateProductList(),
      warehouseRepo.getWarehouseList(reload: true),
    ]);
  }

  void getWarehouse() {
    warehouseList.clear();
    warehouseList.addAll(warehouseRepo.warehouseList);
    update();
  }

  @override
  void onInit() async {
    isEditMode = Get.arguments?['isEditMode'] ?? false;
    getWarehouse();
    await _checkIfEditMode(isEditMode).then((_) => update());

    if (!isEditMode) {
      dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
      userInfoRepo.getNextInvoice().then((value) {
        final invoice = value?.stockTransferInvoice?.split('-').join('');

        if (invoice != null) {
          invoiceController.text = invoice;
        }
      });
    }

    super.onInit();
  }

  Future<String?> handleGeneratingInvoice(stlm.StockTransfer transfer) async {
    final _path = await Get.showOverlay(
      asyncFunction: () async =>
          await InvoicePDFGenerator.generateStockTransferInvoice(
        invoiceModel: imh.convertTransferInvoiceModel(
          userInfoRepo.userInfo!,
          transferData: transfer,
        ),
        settingsModel: _businessSettings.invoicePrintSettingsModel(),
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    return _path;
  }
}
