import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class StockTransferController extends GetxController {
  //---------------------Repository---------------------//
  final warehouseRepo = WarehouseRepository.getInstance();
  final userInfoRepo = UserInfoRepoSingleton.instance;
  //---------------------Repository---------------------//

  //---------------------Form Field Props---------------------//
  final formKey = GlobalKey<FormState>();
  final itemState = GlobalKey<FormFieldState<List<TransactionableProduct>>>();
  late final invoiceController = TextEditingController();
  late final dateController = TextEditingController();
  late final fromWarehouseNameController = TextEditingController();
  late final toWarehouseNameController = TextEditingController();
  //---------------------Form Field Props---------------------//

  //---------------------Edit Mode---------------------//
  bool isEditMode = false;
  Future<void> _checkIfEditMode() async {}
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

    final _result = await Get.showOverlay(
      asyncFunction: () async => await warehouseRepo.addStockTransfer(
        transferDate: dateController.text.addTimeWithDate(
          DateFormat("hh:mm:ss").format(DateTime.now()),
        ),
        fromWarehouse: selectedFromWarehouse.value,
        toWarehouse: selectedToWarehouse.value,
        totalAmount: _totalAmount,
        totalQty: _totalQty.toInt(),
        items: selectedProducts,
      ),
      loadingWidget: AcnooLoadingWidget(),
    );

    if (_result != null) {
      final statusCode = _result['statusCode'] as int?;

      if (statusCode != null && statusCode >= 200 && statusCode <= 299) {
        await warehouseRepo.getWarehouseList(reload: true);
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

  @override
  void onInit() {
    isEditMode = Get.arguments?['isEditMode'] ?? false;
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
