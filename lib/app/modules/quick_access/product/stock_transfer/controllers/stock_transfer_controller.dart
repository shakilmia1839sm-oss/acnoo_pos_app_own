import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';

class StockTransferController extends GetxController {
  //---------------------Repository---------------------//
  final warehouseRepo = WarehouseRepository.getInstance();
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
  //---------------------Stock Transfer Field---------------------//

  @override
  void onInit() {
    isEditMode = Get.arguments?['isEditMode'] ?? false;
    if (!isEditMode) {
      dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    }

    super.onInit();
  }
}
