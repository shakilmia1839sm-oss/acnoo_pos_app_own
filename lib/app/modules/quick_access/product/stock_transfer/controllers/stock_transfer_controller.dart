import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/products/warehouse/stock_transfer_list_model.dart'
    as stlm;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../data/products/products/products_repo.dart';
import '../../warehouse_list/controllers/warehouse_list_controller.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class StockTransferController extends GetxController {
  //---------------------Repository---------------------//
  final warehouseRepo = WarehouseRepository.getInstance();
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final productRepo = ProductRepoSingleton.instance;
  //---------------------Repository---------------------//

  //---------------------Form Field Props---------------------//
  final formKey = GlobalKey<FormState>();
  final itemState = GlobalKey<FormFieldState<List<TransactionableProduct>>>();
  late final invoiceController = TextEditingController();
  late final dateController = TextEditingController();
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
      invoiceController.text = "${_data.prefix}-${_data.invoice}";
      _stockTransferId = _data.id;
    }
    selectedFromWarehouse(_data.fromWarehouseId);
    selectedToWarehouse(_data.toWarehouseId);
    //------------Set Invoice Fields------------//

    //------------Retrieve Transfered Items------------//
    final _transferedItems = _data.stockTransferDetails?.map((item) {
      return TransactionableProduct(
        productId: item.productId.toString(),
        productName: item.fromStock?.product?.name ?? 'N/A',
        quantity: item.quantity ?? 0,
        freeQuantity: item.freeQuantity ?? 0,
        purchasePrice: item.purchasePrice ?? 0,
        salePrice: item.salePrice ?? 0,
        wholesalePrice: item.wholesalePrice ?? 0,
        dealerPrice: item.dealerPrice ?? 0,
        serialNo: item.serialNo,
      );
    }).toList();
    //------------Retrieve Transfered Items------------//
  }
  //---------------------Edit Mode---------------------//

  //---------------------Stock Transfer Field---------------------//
  Rx<int?> selectedFromWarehouse = Rx<int?>(null);
  Rx<int?> selectedToWarehouse = Rx<int?>(null);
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
        fromWarehouse: selectedFromWarehouse.value,
        toWarehouse: selectedToWarehouse.value,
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
        Get.back(closeOverlays: true, result: true);
        return;
      }
    }

    showScaffoldToast(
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

  @override
  void onInit() async {
    isEditMode = Get.arguments?['isEditMode'] ?? false;
    await _checkIfEditMode(isEditMode).then((_) => update());

    if (!isEditMode) {
      dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
      userInfoRepo.getNextInvoice().then((value) {
        final invoice = value?.stockTransferInvoice?.toString();

        if (invoice != null) {
          invoiceController.text = invoice;
        }
      });
    }

    super.onInit();
  }
}
