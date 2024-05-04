import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/products/purchase/purchase_repo.dart';
import '../../../../../data/products/purchase/purchase_return_list_model.dart'
    as prlm;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';

import '../../../../../data/products/purchase/purchase_list_model.dart' as pLm;

import '../../../../../data/products/warehouse/warehouse_model.dart' as wm;
import '../../../../../data/products/products/products_model.dart' as pm;
import '../../../../../data/products/colors/colors_model.dart' as pCm;
import '../../../../../data/products/sizes/sizes_model.dart' as pSm;
import '../../../../../data/products/weight/weights_mode.dart' as pWm;
import '../../../../../data/products/capacity/capacities_model.dart' as pCpm;
import '../../../../../data/products/types/types_model.dart' as pTm;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';

class AddPurchaseReturnController extends GetxController {
  //--------API Repos---------//
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final productRepo = ProductRepoSingleton.instance;
  final purchaseRepo = PurchaseRepoSingleton.instance;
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

  //---------------Check If Edit Mode---------------//
  bool isEditMode = false;
  Future<void> _checkIfEditMode(bool mode) async {
    // if (!mode || Get.arguments?['returnInvoice'] is! sRm.SaleReturnData) return;
    // final _data = Get.arguments?['returnInvoice'] as sRm.SaleReturnData;

    // // Set Return Invoice Number
    // if (_data.prefix?.isNotEmpty == true && _data.invoice?.isNotEmpty == true) {
    //   invoiceNumberController.text = "${_data.prefix}-${_data.invoice}";
    // }

    // // Invoice Party
    // if (_data.party != null) {
    //   invoiceParty = slm.Party.fromJson(_data.party!.toJson());
    //   partyNameController.text = invoiceParty?.name ?? '';
    // }

    // // Retrieve Return Items
    // if (_data.sale?.purchaseDetails?.isNotEmpty == true &&
    //     _data.saleReturnDetails?.isNotEmpty == true) {
    //   addedItems.clear();
    //   _invoicePaymentType = _data.sale?.paymentTypeId;

    //   final _partyType = _data.party?.partyType;

    //   final _saleList = _data.sale!.purchaseDetails!;
    //   final _returnList = _data.saleReturnDetails!;

    //   _saleList.forEach(
    //     (sItem) {
    //       final _returnedItem = _returnList.firstWhereOrNull(
    //         (element) => element.productId == sItem.productId,
    //       );

    //       final bool _isVariation =
    //           (sItem.variation != null && sItem.variation!.isNotEmpty);

    //       List<pm.CustomVariation> _variationList = [];
    //       if (_isVariation) {
    //         wm.Warehouse? _warehouse;
    //         if (sItem.warehouseId != null) {
    //           warehouseRepo.getWarehouseList().then(
    //                 (_) => _warehouse =
    //                     warehouseRepo.warehouseList.firstWhereOrNull(
    //                   (element) => element.id == sItem.warehouseId,
    //                 ),
    //               );
    //         }
    //         final _variation = pm.CustomVariation(
    //           id: _variationList.length + 1,
    //           color: pCm.ProductColor(
    //             id: sItem.productStock?.colorId,
    //             name: sItem.productStock?.color?.name,
    //           ),
    //           size: pSm.ProductSize(
    //             id: sItem.productStock?.size?.id,
    //             name: sItem.productStock?.size?.name,
    //           ),
    //           weight: pWm.Weight(
    //             id: sItem.productStock?.weight?.id,
    //             name: sItem.productStock?.weight?.name,
    //           ),
    //           capacity: pCpm.Capacity(
    //             id: sItem.productStock?.capacity?.id,
    //             name: sItem.productStock?.capacity?.name,
    //           ),
    //           type: pTm.Types(
    //             id: sItem.productStock?.type?.id,
    //             name: sItem.productStock?.type?.name,
    //           ),
    //           purchasePrice: sItem.purchasePrice,
    //           salePrice: _partyType == "3"
    //               ? sItem.salePrice
    //               : sItem.productStock?.salePrice,
    //           dealerPrice: _partyType == "2"
    //               ? sItem.salePrice
    //               : sItem.productStock?.dealerPrice,
    //           wholesalePrice: _partyType == "4"
    //               ? sItem.salePrice
    //               : sItem.productStock?.wholesalePrice,
    //           discountType: sItem.productStock?.discountType,
    //           discount: sItem.productStock?.discount,
    //           quantity: sItem.quantity,
    //           freeQuantity: sItem.freeQuantity,
    //           serialNo: sItem.serialNo,
    //           freeSerialNo: sItem.freeSerialNo,
    //           lowQuantity: sItem.productStock?.lowQuantity,
    //           warehouse: _warehouse,
    //         );
    //         _variationList.add(_variation);
    //       }

    //       String? _warehouseName;
    //       if (sItem.warehouseId != null) {
    //         warehouseRepo.getWarehouseList().then(
    //               (_) => _warehouseName = warehouseRepo.warehouseList
    //                   .firstWhereOrNull((_w) => _w.id == sItem.warehouseId)
    //                   ?.name,
    //             );
    //       }

    //       final _isPercentDiscount = sItem.discountType == "Percentage";
    //       num _cashDiscount = 0;
    //       num _percentDiscount = 0;
    //       if (_isPercentDiscount) {
    //         _percentDiscount = sItem.discount ?? 0;
    //         _cashDiscount = _calculateDiscount(
    //           basePrice: sItem.productStock?.salePrice ?? 0,
    //           value: _percentDiscount,
    //           isPercent: true,
    //         );
    //       } else {
    //         _cashDiscount = sItem.discount ?? 0;
    //         _percentDiscount = _calculateDiscount(
    //           basePrice: sItem.productStock?.salePrice ?? 0,
    //           value: _percentDiscount,
    //         );
    //       }

    //       List<String>? _prevSerial = [
    //         ...(_returnedItem?.serialNo ?? []),
    //         ...(sItem.serialNo ?? []),
    //       ];

    //       List<String>? _prevFreeSerial = [
    //         ...(_returnedItem?.freeSerialNo ?? []),
    //         ...(sItem.freeSerialNo ?? []),
    //         ...(_returnedItem?.saleFreeSerialNo ?? []),
    //         ...(sItem.saleFreeSerialNo ?? []),
    //       ];
    //       List<String>? _selectedSerial = [
    //         ...(_returnedItem?.serialNo ?? []),
    //         // ...(_returnedItem?.saleFreeSerialNo ?? []),
    //       ];

    //       List<String>? _selectedFreeSerial = [
    //         ...(_returnedItem?.freeSerialNo ?? []),
    //       ];

    //       num _pQty = (sItem.quantity ?? 0) +
    //           (sItem.saleFreeQuantity ?? 0) +
    //           (_returnedItem?.quantity ?? 0) +
    //           (_returnedItem?.saleFreeQuantity ?? 0);
    //       num _pFQty =
    //           (sItem.freeQuantity ?? 0) + (_returnedItem?.freeQuantity ?? 0);

    //       final _retrivedItem = TransactionableProduct(
    //         productId: sItem.productId!.toString(),
    //         productName: sItem.productStock?.product?.name ?? 'N/A',
    //         purchasePrice: sItem.purchasePrice ?? 0,
    //         salePrice: (_partyType == "3"
    //                 ? sItem.salePrice
    //                 : sItem.productStock?.salePrice) ??
    //             0,
    //         wholesalePrice: (_partyType == "4"
    //                 ? sItem.salePrice
    //                 : sItem.productStock?.wholesalePrice) ??
    //             0,
    //         dealerPrice: (_partyType == "2"
    //                 ? sItem.salePrice
    //                 : sItem.productStock?.dealerPrice) ??
    //             0,
    //         productType: _isVariation
    //             ? TransactionableProductType.VARIATION
    //             : TransactionableProductType.STANDARD,
    //         stockCode: sItem.stockCode,
    //         quantity: _returnedItem?.quantity ?? 0,
    //         freeQuantity: _returnedItem?.freeQuantity ?? 0,
    //         selectedSerialNo: _selectedSerial,
    //         selectedfreeSerialNo: _selectedFreeSerial,
    //         serialNo: _prevSerial,
    //         freeSerialNo: _prevFreeSerial,
    //         productQuantity: _pQty.toInt(),
    //         productFreeQuantity: _pFQty.toInt(),
    //         discount: _cashDiscount,
    //         discountInPercent: _percentDiscount,
    //         isPercentDiscount: _isPercentDiscount,
    //         unit: pm.Brand(
    //           id: sItem.productStock?.product?.unitId,
    //           // name: sItem.productStock?.product?.unit?.name,
    //         ),
    //         warehouseId: sItem.productStock?.warehouseId,
    //         warehouseName: _warehouseName,
    //         variation: _variationList,
    //       );

    //       _refItems.add(_retrivedItem);
    //       addedItems.add(_retrivedItem);
    //     },
    //   );
    // }
    // print(addedItems.length);

    // //Return Date
    // dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());

    // invoiceTotalAmount(_data.sale?.grandTotal ?? 0);
    // invoicePaidAmount(_data.sale?.paidAmount ?? 0);
    // invoiceDueAmount(_data.sale?.dueAmount ?? 0);
  }
  //---------------Check If Edit Mode---------------//

  //-------------------------Sale Invoice Data Retrival-------------------------//
  RxList<TransactionableProduct> addedItems = <TransactionableProduct>[].obs;
  int? purchaseId;
  pLm.Party? invoiceParty;
  int? _invoicePaymentType;

  Future<void> _setPurchaseInvoiceData() async {
    final _data = Get.arguments?['returnData'];
    if (_data == null || _data is! pLm.PurchaseData) return;
    invoiceParty = _data.party;
    purchaseId = _data.id;

    String? _invoiceNumber;
    await _retriveAddedPurchaseItems(_data);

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

  Future<void> _retriveAddedPurchaseItems(
    pLm.PurchaseData? purchaseData,
  ) async {
    if (purchaseData == null) return;
    addedItems.clear();
    _invoicePaymentType = purchaseData.paymentTypeId;

    for (final _purchaseItem in purchaseData.purchaseDetails!) {
      //-----------Retrieve Variation List-----------//
      final bool _isVariation = (_purchaseItem.variation != null &&
          _purchaseItem.variation!.isNotEmpty);

      List<pm.CustomVariation> _variationList = [];
      wm.Warehouse? _warehouse;
      if (_purchaseItem.warehouseId != null) {
        await warehouseRepo.getWarehouseList().then(
              (_) => _warehouse = warehouseRepo.warehouseList.firstWhereOrNull(
                (element) => element.id == _purchaseItem.warehouseId,
              ),
            );
      }

      if (_isVariation) {
        final _variation = pm.CustomVariation(
          id: _variationList.length + 1,
          color: pCm.ProductColor(
            id: _purchaseItem.productStock?.color?.id,
            name: _purchaseItem.productStock?.color?.name,
          ),
          size: pSm.ProductSize(
            id: _purchaseItem.productStock?.size?.id,
            name: _purchaseItem.productStock?.size?.name,
          ),
          weight: pWm.Weight(
            id: _purchaseItem.productStock?.weight?.id,
            name: _purchaseItem.productStock?.weight?.name,
          ),
          capacity: pCpm.Capacity(
            id: _purchaseItem.productStock?.capacity?.id,
            name: _purchaseItem.productStock?.capacity?.name,
          ),
          type: pTm.Types(
            id: _purchaseItem.productStock?.type?.id,
            name: _purchaseItem.productStock?.type?.name,
          ),
          warehouse: _warehouse,
        );
        _variationList.add(_variation);
      }
      //-----------Retrieve Variation List-----------//

      List<String> _prevSerial = _purchaseItem.serialNo ?? [];
      List<String>? _prevFreeSerial = _purchaseItem.freeSerialNo ?? [];

      int _pQty = _purchaseItem.quantity ?? 0;
      int _pFQty = _purchaseItem.freeQuantity ?? 0;
      final _isPercentDiscount = _purchaseItem.discountType == "Percentage";

      num _cashDiscount = 0;
      num _percentDiscount = 0;
      if (_isPercentDiscount) {
        _percentDiscount = _purchaseItem.discount ?? 0;
        _cashDiscount = _calculateDiscount(
          basePrice: _purchaseItem.productStock?.salePrice ?? 0,
          value: _percentDiscount,
          isPercent: true,
        );
      } else {
        _cashDiscount = _purchaseItem.discount ?? 0;
        _percentDiscount = _calculateDiscount(
          basePrice: _purchaseItem.productStock?.salePrice ?? 0,
          value: _percentDiscount,
        );
      }

      final _retrivedRefItem = TransactionableProduct(
        productId: _purchaseItem.productId!.toString(),
        productName: _purchaseItem.productStock?.product?.name ?? '',
        purchasePrice: _purchaseItem.purchasePrice ?? 0,
        salePrice: _purchaseItem.salePrice ?? 0,
        wholesalePrice: _purchaseItem.salePrice ?? 0,
        dealerPrice: _purchaseItem.salePrice ?? 0,
        productType: _isVariation
            ? TransactionableProductType.VARIATION
            : TransactionableProductType.STANDARD,
        stockCode: _purchaseItem.stockCode,
        productQuantity: _pQty,
        productFreeQuantity: _pFQty,
        quantity: 0,
        freeQuantity: 0,
        serialNo: _prevSerial,
        freeSerialNo: _prevFreeSerial,
        selectedSerialNo: [],
        selectedfreeSerialNo: [],
        discount: _cashDiscount,
        discountInPercent: _percentDiscount,
        isPercentDiscount: _isPercentDiscount,
        unit: pm.Brand(
          id: _purchaseItem.productStock?.product?.unit?.id,
          name: _purchaseItem.productStock?.product?.unit?.name,
        ),
        warehouseId: _purchaseItem.productStock?.warehouseId,
        warehouseName: _warehouse?.name,
        variation: _variationList,
      );

      addedItems.add(_retrivedRefItem);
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

  Future<void> handleReturnPurchase() async {
    if (invoiceParty == null || userInfoRepo.userInfo == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await purchaseRepo.addPurchaseReturn(
        purchaseId: purchaseId!,
        partyId: invoiceParty!.id,
        userId: userInfoRepo.userInfo!.id!,
        returnDate: dateController.text.addTimeWithDate(
          DateFormat("hh:mm:ss").format(DateTime.now()),
        ),
        items: addedItems,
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
        message: 'Something went wrong!, please try again.',
      );
    }

    int _statusCode = _result['statusCode'];

    if (_statusCode >= 200 && _statusCode <= 299) {
      productRepo.updateProductList();
      partiesRepo.updatePartiesList();

      final _purchaseReturnInvoice =
          _result['message']?['data']?['purchase_return'];
      prlm.PurchaseReturn _returnInvoice =
          prlm.PurchaseReturn.fromJson(_purchaseReturnInvoice);

      Get.offNamed(
        '/invoice-print-setting',
        arguments: {'invoiceData': _returnInvoice},
      );
      print(_purchaseReturnInvoice);
    } else {
      return showScaffoldToast(
        context: Get.context!,
        message: _result["message"]?["message"]?.toString() ?? 'Unknown error',
      );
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
      (p, eV) => p + (eV.purchasePrice * eV.quantity),
    );

    return _totalReturnAmount;
  }
  //-------------------------Return Submit-------------------------//

  @override
  void onInit() async {
    isEditMode = Get.arguments?['isEditMode'] ?? false;

    if (isEditMode) {
      await _checkIfEditMode(isEditMode).then((_) => update());
    } else {
      await _setPurchaseInvoiceData().then((_) => update());
    }

    super.onInit();
  }
}
