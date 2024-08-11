import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/sales/sale/return_sales_model.dart' as sRm;
import '../../../../../data/business/sales/sale/sales_list_model.dart' as slm;
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/products/capacity/capacities_model.dart' as pCpm;
import '../../../../../data/products/colors/colors_model.dart' as pCm;
import '../../../../../data/products/products/products_model.dart' as pm;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/sizes/sizes_model.dart' as pSm;
import '../../../../../data/products/types/types_model.dart' as pTm;
import '../../../../../data/products/warehouse/warehouse_model.dart' as wm;
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/products/weight/weights_mode.dart' as pWm;
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../sales/sales_list/controllers/sales_list_controller.dart';
import '../../return_list/controllers/return_list_controller.dart';

class AddSaleReturnController extends GetxController {
  //--------API Repos---------//
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final productRepo = ProductRepoSingleton.instance;
  final salesRepo = SalesRepoSingleton.instance;
  final partiesRepo = PartiesRepoSingleton.instance;
  final warehouseRepo = WarehouseRepository.getInstance();
  //--------API Repos---------//

  //-------------------------Form Field Props-------------------------//
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  late final invoiceNumberController = TextEditingController();
  late final dateController = TextEditingController();
  late final partyNameController = TextEditingController();
  late final returnByController = TextEditingController();
  late final descriptionController = TextEditingController();
  //-------------------------Form Field Props-------------------------//

  //-------------------------Sale Invoice Data Retrival-------------------------//
  RxList<TransactionableProduct> addedItems = <TransactionableProduct>[].obs;
  List<TransactionableProduct> _refItems = <TransactionableProduct>[];
  int? _saleId;
  slm.Party? invoiceParty;
  int? _invoicePaymentType;
  Future<void> _setSaleInvoiceData() async {
    final _data = Get.arguments?['returnData'];
    if (_data == null || _data is! slm.SaleData) return;
    invoiceParty = _data.party;
    _saleId = _data.id;

    String? _invoiceNumber;
    await _retriveAddedSaleItems(_data);

    if ((_data.prefix != null && _data.prefix!.isNotEmpty) &&
        (_data.invoice != null && _data.invoice!.isNotEmpty)) {
      _invoiceNumber = _data.prefix! + _data.invoice!;
    }

    // Invoice Number
    invoiceNumberController.text = _invoiceNumber ?? '';

    //Return Date
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());

    // Party Name
    partyNameController.text = invoiceParty?.name ?? '';

    invoiceTotalAmount(_data.grandTotal);
    invoicePaidAmount(_data.paidAmount);
    invoiceDueAmount(_data.dueAmount);
  }

  Future<void> _retriveAddedSaleItems(slm.SaleData? saleData) async {
    if (saleData == null) return;
    addedItems.clear();
    _invoicePaymentType = saleData.paymentTypeId;

    for (final _saleItem in saleData.saleDetails!) {
      //-----------Retrieve Variation List-----------//
      final bool _isVariation =
          (_saleItem.variation != null && _saleItem.variation!.isNotEmpty);
      List<pm.CustomVariation> _variationList = [];
      wm.Warehouse? _warehouse;
      if (_isVariation) {
        if (_saleItem.productStock?.warehouseId != null) {
          await warehouseRepo.getWarehouseList().then(
                (_) =>
                    _warehouse = warehouseRepo.warehouseList.firstWhereOrNull(
                  (element) =>
                      element.id == _saleItem.productStock?.warehouseId,
                ),
              );
        }
        final _variation = pm.CustomVariation(
          id: _variationList.length + 1,
          color: pCm.ProductColor(
            id: _saleItem.productStock?.color?.id,
            name: _saleItem.productStock?.color?.name,
          ),
          size: pSm.ProductSize(
            id: _saleItem.productStock?.size?.id,
            name: _saleItem.productStock?.size?.name,
          ),
          weight: pWm.Weight(
            id: _saleItem.productStock?.weight?.id,
            name: _saleItem.productStock?.weight?.name,
          ),
          capacity: pCpm.Capacity(
            id: _saleItem.productStock?.capacity?.id,
            name: _saleItem.productStock?.capacity?.name,
          ),
          type: pTm.Types(
            id: _saleItem.productStock?.type?.id,
            name: _saleItem.productStock?.type?.name,
          ),
          warehouse: _warehouse,
        );
        _variationList.add(_variation);
      } else {
        await warehouseRepo.getWarehouseList().then(
              (_) => _warehouse = warehouseRepo.warehouseList.firstWhereOrNull(
                  (element) => element.id == _saleItem.warehouseId),
            );
      }
      //-----------Retrieve Variation List-----------//

      List<String>? _prevSerial = [
        ...(_saleItem.serialNo ?? []),
        ...(_saleItem.productStock?.serialNo ?? []),
      ];
      List<String>? _prevFreeSerial = [
        ...(_saleItem.freeSerialNo ?? []),
        ...(_saleItem.saleFreeSerialNo ?? []),
        ...(_saleItem.productStock?.freeSerialNo ?? []),
      ];

      List<String>? _selectedSerial = [
        ...(_saleItem.serialNo ?? []),
        ...(_saleItem.saleFreeSerialNo ?? []),
      ];
      List<String>? _selectedFreeSerial = [
        ...(_saleItem.freeSerialNo ?? []),
      ];

      int _pQty =
          (_saleItem.quantity ?? 0) + (_saleItem.productStock?.quantity ?? 0);
      int _pFQty = (_saleItem.freeQuantity ?? 0) +
          (_saleItem.saleFreeQuantity ?? 0) +
          (_saleItem.productStock?.freeQuantity ?? 0);

      int _sQty = (_saleItem.quantity ?? 0) + (_saleItem.saleFreeQuantity ?? 0);
      int _sFQty = _saleItem.freeQuantity ?? 0;

      final _isPercentDiscount = _saleItem.discountType == "Percentage";

      num _cashDiscount = 0;
      num _percentDiscount = 0;
      if (_isPercentDiscount) {
        _percentDiscount = _saleItem.discount ?? 0;
        _cashDiscount = _calculateDiscount(
          basePrice: _saleItem.productStock?.salePrice ?? 0,
          value: _percentDiscount,
          isPercent: true,
        );
      } else {
        _cashDiscount = _saleItem.discount ?? 0;
        _percentDiscount = _calculateDiscount(
          basePrice: _saleItem.productStock?.salePrice ?? 0,
          value: _percentDiscount,
        );
      }

      final _partyType = saleData.party?.partyType;

      final _retrivedRefItem = TransactionableProduct(
        productId: _saleItem.productId!.toString(),
        productName: _saleItem.productStock?.product?.name ?? '',
        purchasePrice: _saleItem.purchasePrice ?? 0,
        salePrice: (_partyType == "3"
                ? _saleItem.salePrice
                : _saleItem.productStock?.salePrice) ??
            0,
        wholesalePrice: (_partyType == "4"
                ? _saleItem.salePrice
                : _saleItem.productStock?.wholesalePrice) ??
            0,
        dealerPrice: (_partyType == "2"
                ? _saleItem.salePrice
                : _saleItem.productStock?.dealerPrice) ??
            0,
        productType: _isVariation
            ? TransactionableProductType.VARIATION
            : TransactionableProductType.STANDARD,
        stockCode: _saleItem.stockCode,
        productQuantity: _pQty,
        productFreeQuantity: _pFQty,
        quantity: _sQty,
        freeQuantity: _sFQty,
        serialNo: _prevSerial,
        freeSerialNo: _prevFreeSerial,
        selectedSerialNo: _selectedSerial,
        selectedfreeSerialNo: _selectedFreeSerial,
        discount: _cashDiscount,
        discountInPercent: _percentDiscount,
        isPercentDiscount: _isPercentDiscount,
        unit: pm.Brand(
          id: _saleItem.productStock?.product?.unit?.id,
          name: _saleItem.productStock?.product?.unit?.name,
        ),
        warehouseId: _saleItem.productStock?.warehouseId,
        warehouseName: _warehouse?.name,
        variation: _variationList,
      );
      _refItems.add(_retrivedRefItem);

      int _returnMaxQty =
          (_saleItem.quantity ?? 0) + (_saleItem.saleFreeQuantity ?? 0);

      addedItems.add(_retrivedRefItem.copyWith(
        productQuantity: _returnMaxQty,
        productFreeQuantity: 0,
        quantity: 0,
        freeQuantity: 0,
        serialNo: _saleItem.serialNo,
        freeSerialNo: _saleItem.saleFreeSerialNo,
        selectedSerialNo: [],
        selectedfreeSerialNo: [],
      ));
    }
  }

  num _calculateDiscount({
    required num basePrice,
    required num value,
    bool isPercent = false,
  }) {
    if (isPercent) {
      // If the discount is in percentage
      if (value >= 0 && value <= 100) {
        num _discountInCash = (value * basePrice) / 100;
        return _discountInCash;
      }
    } else {
      // If the discount is a fixed value
      if (value > 0) {
        num _discountInPercent = (value / basePrice) * 100;
        return _discountInPercent;
      }
    }

    return 0;
  }
  //-------------------------Sale Invoice Data Retrival-------------------------//

  //---------------Check If Edit Mode---------------//
  bool isEditMode = false;
  int? _returnId;
  Future<void> _checkIfEditMode(bool mode) async {
    if (!mode || Get.arguments?['returnInvoice'] is! sRm.SaleReturnData) return;
    final _data = Get.arguments?['returnInvoice'] as sRm.SaleReturnData;

    // Set Return Invoice Number
    if (_data.prefix?.isNotEmpty == true && _data.invoice?.isNotEmpty == true) {
      invoiceNumberController.text = "${_data.prefix}-${_data.invoice}";
      _returnId = _data.id;
      _saleId = _data.saleId;
    }

    // Invoice Party
    if (_data.party != null) {
      invoiceParty = slm.Party.fromJson(_data.party!.toJson());
      partyNameController.text = invoiceParty?.name ?? '';
    }

    // Retrieve Return Items
    if (_data.sale?.saleDetails?.isNotEmpty == true &&
        _data.saleReturnDetails?.isNotEmpty == true) {
      addedItems.clear();
      _invoicePaymentType = _data.sale?.paymentTypeId;

      final _partyType = _data.party?.partyType;

      final _saleList = _data.sale!.saleDetails!;
      final _returnList = _data.saleReturnDetails!;

      _saleList.forEach(
        (sItem) {
          final _returnedItem = _returnList.firstWhereOrNull(
            (element) => element.stockCode == sItem.stockCode,
          );

          final bool _isVariation =
              (sItem.variation != null && sItem.variation!.isNotEmpty);

          wm.Warehouse? _warehouse;
          if (sItem.warehouseId != null) {
            warehouseRepo.getWarehouseList().then(
                  (_) =>
                      _warehouse = warehouseRepo.warehouseList.firstWhereOrNull(
                    (element) => element.id == sItem.warehouseId,
                  ),
                );
          }

          List<pm.CustomVariation> _variationList = [];
          if (_isVariation) {
            final _variation = pm.CustomVariation(
              id: _variationList.length + 1,
              color: pCm.ProductColor(
                id: sItem.productStock?.colorId,
                name: sItem.productStock?.color?.name,
              ),
              size: pSm.ProductSize(
                id: sItem.productStock?.size?.id,
                name: sItem.productStock?.size?.name,
              ),
              weight: pWm.Weight(
                id: sItem.productStock?.weight?.id,
                name: sItem.productStock?.weight?.name,
              ),
              capacity: pCpm.Capacity(
                id: sItem.productStock?.capacity?.id,
                name: sItem.productStock?.capacity?.name,
              ),
              type: pTm.Types(
                id: sItem.productStock?.type?.id,
                name: sItem.productStock?.type?.name,
              ),
              purchasePrice: sItem.purchasePrice,
              salePrice: _partyType == "3"
                  ? sItem.salePrice
                  : sItem.productStock?.salePrice,
              dealerPrice: _partyType == "2"
                  ? sItem.salePrice
                  : sItem.productStock?.dealerPrice,
              wholesalePrice: _partyType == "4"
                  ? sItem.salePrice
                  : sItem.productStock?.wholesalePrice,
              discountType: sItem.productStock?.discountType,
              discount: sItem.productStock?.discount,
              // quantity: sItem.quantity,
              // freeQuantity: sItem.freeQuantity,
              // serialNo: sItem.serialNo,
              // freeSerialNo: sItem.freeSerialNo,
              // lowQuantity: sItem.productStock?.lowQuantity,
              warehouse: _warehouse,
            );
            _variationList.add(_variation);
          }

          final _isPercentDiscount = sItem.discountType == "Percentage";
          num _cashDiscount = 0;
          num _percentDiscount = 0;
          if (_isPercentDiscount) {
            _percentDiscount = sItem.discount ?? 0;
            _cashDiscount = _calculateDiscount(
              basePrice: sItem.productStock?.salePrice ?? 0,
              value: _percentDiscount,
              isPercent: true,
            );
          } else {
            _cashDiscount = sItem.discount ?? 0;
            _percentDiscount = _calculateDiscount(
              basePrice: sItem.productStock?.salePrice ?? 0,
              value: _percentDiscount,
            );
          }

          List<String>? _prevSerial = [
            ...(_returnedItem?.serialNo ?? []),
            ...(sItem.serialNo ?? []),
          ];

          List<String>? _prevFreeSerial = [
            ...(_returnedItem?.freeSerialNo ?? []),
            ...(_returnedItem?.saleFreeSerialNo ?? []),
            ...(sItem.freeSerialNo ?? []),
            ...(sItem.saleFreeSerialNo ?? []),
          ];

          List<String>? _selectedSerial = [
            ...(_returnedItem?.serialNo ?? []),
            ...(_returnedItem?.saleFreeSerialNo ?? []),
          ];

          List<String>? _selectedFreeSerial = [
            ...(_returnedItem?.freeSerialNo ?? []),
          ];

          num _pQty = (sItem.quantity ?? 0) +
              (sItem.saleFreeQuantity ?? 0) +
              (_returnedItem?.quantity ?? 0) +
              (_returnedItem?.saleFreeQuantity ?? 0);

          num _pFQty =
              (sItem.freeQuantity ?? 0) + (_returnedItem?.freeQuantity ?? 0);

          num _returnQty = (_returnedItem?.quantity ?? 0) +
              (_returnedItem?.saleFreeQuantity ?? 0);

          num _returnFreeQty = (_returnedItem?.freeQuantity ?? 0);

          final _retrivedItem = TransactionableProduct(
            productId: sItem.productId!.toString(),
            productName: sItem.productStock?.product?.name ?? 'N/A',
            purchasePrice: sItem.purchasePrice ?? 0,
            salePrice: (_partyType == "3"
                    ? sItem.salePrice
                    : sItem.productStock?.salePrice) ??
                0,
            wholesalePrice: (_partyType == "4"
                    ? sItem.salePrice
                    : sItem.productStock?.wholesalePrice) ??
                0,
            dealerPrice: (_partyType == "2"
                    ? sItem.salePrice
                    : sItem.productStock?.dealerPrice) ??
                0,
            productType: _isVariation
                ? TransactionableProductType.VARIATION
                : TransactionableProductType.STANDARD,
            stockCode: sItem.stockCode,
            quantity: _returnQty,
            freeQuantity: _returnFreeQty,
            selectedSerialNo: _selectedSerial,
            selectedfreeSerialNo: _selectedFreeSerial,
            serialNo: _prevSerial,
            freeSerialNo: _prevFreeSerial,
            productQuantity: _pQty.toInt(),
            productFreeQuantity: _pFQty.toInt(),
            discount: _cashDiscount,
            discountInPercent: _percentDiscount,
            isPercentDiscount: _isPercentDiscount,
            unit: pm.Brand(
              id: sItem.productStock?.product?.unitId,
              // name: sItem.productStock?.product?.unit?.name,
            ),
            warehouseId: sItem.productStock?.warehouseId,
            warehouseName: _warehouse?.name,
            variation: _variationList,
          );

          _refItems.add(_retrivedItem);
          addedItems.add(_retrivedItem);
        },
      );
    }

    //Return Date
    if (_data.returnDate != null) {
      dateController.text = DateFormat('dd/MM/yyyy').format(_data.returnDate!);
    }

    invoiceTotalAmount(_data.sale?.grandTotal ?? 0);
    invoicePaidAmount(_data.sale?.paidAmount ?? 0);
    invoiceDueAmount(_data.sale?.dueAmount ?? 0);
  }

  //---------------Check If Edit Mode---------------//

  //-------------------------Return Calculation-------------------------//
  RxNum invoiceTotalAmount = RxNum(0);
  RxNum invoicePaidAmount = RxNum(0);
  RxNum invoiceDueAmount = RxNum(0);
  //-------------------------Return Calculation-------------------------//

  //-------------------------Return Submit-------------------------//
  RxString selectedPayment = RxString('cash');
  //-----------Image Picker Functions----------//
  final _imagePickerController = Get.put<AcnooImagePickerController>(
    AcnooImagePickerController(),
  );
  Rx<File?> image = Rx<File?>(null);
  void pickImage(bool isCamera) async {
    final tempImage = isCamera
        ? await _imagePickerController.cameraImage()
        : await _imagePickerController.galleryImage();

    if (tempImage != null) {
      image(tempImage);
      update();
    }
  }
  //-----------Image Picker Functions----------//

  int calculateQuantity() {
    final _qty = addedItems.fold<num>(0, (p, eV) => p + eV.quantity);
    return _qty.toInt();
  }

  num calculateReturnTotal() {
    final _totalReturnAmount = addedItems.fold<num>(
      0,
      (p, eV) =>
          p +
          (eV.quantity *
              switch (invoiceParty?.partyType) {
                "2" => eV.dealerPrice,
                "3" => eV.salePrice,
                "4" => eV.wholesalePrice,
                _ => eV.salePrice,
              }),
    );

    return _totalReturnAmount;
  }

  Future<void> handleAddReturnSale() async {
    if (invoiceParty == null || userInfoRepo.userInfo == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await salesRepo.addSaleReturn(
        saleId: _saleId!,
        partyId: invoiceParty?.id,
        partyType: invoiceParty?.partyType,
        userId: userInfoRepo.userInfo!.id!,
        returnDate: dateController.text.addTimeWithDate(
          DateFormat("hh:mm:ss").format(DateTime.now()),
        ),
        items: addedItems,
        refItems: _refItems,
        totalAmount: calculateReturnTotal(),
        grandTotal: calculateReturnTotal(),
        paidAmount: calculateReturnTotal(),
        paymentBy: selectedPayment.value,
        paymentTypeId: _invoicePaymentType!.toString(),
        image: image.value,
        note: descriptionController.text,
      ),
      loadingWidget: const AcnooLoadingWidget(),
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
      final _saleReturnInvoice = _result['message']?['data']?['sale_return'];
      sRm.SaleReturnData _returnInvoice =
          sRm.SaleReturnData.fromJson(_saleReturnInvoice);

      Get.offNamed(
        '/invoice-print-setting',
        arguments: {'invoiceData': _returnInvoice},
      );
    } else {
      return showScaffoldToast(
        context: Get.context!,
        message: _result["message"]?["message"]?.toString() ?? 'Unknown error',
      );
    }
  }

  Future<void> handleEditReturnSale() async {
    if (invoiceParty == null || userInfoRepo.userInfo == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await salesRepo.updateSaleReturn(
        returnId: _returnId!,
        saleId: _saleId!,
        partyId: invoiceParty?.id,
        partyType: invoiceParty?.partyType,
        userId: userInfoRepo.userInfo!.id!,
        returnDate: dateController.text.addTimeWithDate(
          DateFormat("hh:mm:ss").format(DateTime.now()),
        ),
        items: addedItems,
        refItems: _refItems,
        totalAmount: calculateReturnTotal(),
        grandTotal: calculateReturnTotal(),
        paidAmount: calculateReturnTotal(),
        paymentBy: selectedPayment.value,
        paymentTypeId: _invoicePaymentType!.toString(),
        image: image.value,
        note: descriptionController.text,
      ),
      loadingWidget: const AcnooLoadingWidget(),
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

      final _saleReturnInvoice = _result['message']?['data']?['sale_return'];
      sRm.SaleReturnData _returnInvoice =
          sRm.SaleReturnData.fromJson(_saleReturnInvoice);

      Get.offNamed(
        '/invoice-print-setting',
        arguments: {'invoiceData': _returnInvoice},
      );
    } else {
      return showScaffoldToast(
        context: Get.context!,
        message: _result["message"]?["message"]?.toString() ?? 'Unknown error',
      );
    }
  }
  //-------------------------Return Submit-------------------------//

  Future<void> _updateDependency() async {
    if (Get.isRegistered<SalesListController>()) {
      await Future.sync(
        () => Get.find<SalesListController>().pagingController.refresh(),
      );
    } else {
      await Future.sync(
        () => Get.put<SalesListController>(SalesListController())
            .pagingController
            .refresh(),
      );
    }
    if (Get.isRegistered<ReturnListController>()) {
      await Future.sync(
        () => Get.find<ReturnListController>().returnSalesPaging.refresh(),
      );
    } else {
      await Future.sync(
        () => Get.put<ReturnListController>(ReturnListController())
            .returnSalesPaging
            .refresh(),
      );
    }

    await Future.wait([
      productRepo.updateProductList(),
      partiesRepo.updatePartiesList(),
    ]);
  }

  @override
  void onInit() async {
    isEditMode = Get.arguments?['isEditMode'] ?? false;

    if (isEditMode) {
      await _checkIfEditMode(isEditMode).then((_) => update());
    } else {
      await _setSaleInvoiceData().then((_) => update());
    }

    super.onInit();
  }
}
