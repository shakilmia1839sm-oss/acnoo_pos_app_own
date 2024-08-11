import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/products/capacity/capacities_model.dart' as pCpm;
import '../../../../../data/products/colors/colors_model.dart' as pCm;
import '../../../../../data/products/products/products_model.dart' as pm;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/purchase/purchase_list_model.dart' as pLm;
import '../../../../../data/products/purchase/purchase_repo.dart';
import '../../../../../data/products/purchase/purchase_return_list_model.dart'
    as prlm;
import '../../../../../data/products/sizes/sizes_model.dart' as pSm;
import '../../../../../data/products/types/types_model.dart' as pTm;
import '../../../../../data/products/warehouse/warehouse_model.dart' as wm;
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/products/weight/weights_mode.dart' as pWm;
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../purchase/purchase_list/controllers/purchase_list_controller.dart';
import '../../return_list/controllers/return_list_controller.dart';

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
  int? _returnId;
  Future<void> _checkIfEditMode(bool mode) async {
    if (!mode || Get.arguments?['returnInvoice'] is! prlm.PurchaseReturn) {
      return;
    }
    final _data = Get.arguments?['returnInvoice'] as prlm.PurchaseReturn;

    // Set Return Invoice Number
    if (_data.prefix?.isNotEmpty == true && _data.invoice?.isNotEmpty == true) {
      invoiceNumberController.text = "${_data.prefix}${_data.invoice}";
      _returnId = _data.id;
      purchaseId = _data.purchaseId;

      selectedPayment(_data.paymentBy);
    }

    // Invoice Party
    if (_data.party != null) {
      invoiceParty = pLm.Party.fromJson(_data.party!.toJson());
      partyNameController.text = invoiceParty?.name ?? '';
    }

    // Retrieve Return Items
    if (_data.purchase?.purchaseDetails?.isNotEmpty == true &&
        _data.purchaseReturnDetails?.isNotEmpty == true) {
      addedItems.clear();
      _invoicePaymentType = _data.purchase?.paymentTypeId;

      final _partyType = _data.party?.partyType;

      final _purchaseList = _data.purchase!.purchaseDetails!;
      final _returnList = _data.purchaseReturnDetails!;

      _purchaseList.forEach(
        (pItem) {
          final _returnedItem = _returnList.firstWhereOrNull(
            (element) => element.stockCode == pItem.stockCode,
          );

          final bool _isVariation =
              (pItem.variation != null && pItem.variation!.isNotEmpty);

          List<pm.CustomVariation> _variationList = [];
          if (_isVariation) {
            wm.Warehouse? _warehouse;
            if (pItem.warehouseId != null) {
              warehouseRepo.getWarehouseList().then(
                    (_) => _warehouse =
                        warehouseRepo.warehouseList.firstWhereOrNull(
                      (element) => element.id == pItem.warehouseId,
                    ),
                  );
            }
            final _variation = pm.CustomVariation(
              id: _variationList.length + 1,
              color: pCm.ProductColor(
                id: pItem.productStock?.colorId,
                name: pItem.productStock?.color?.name,
              ),
              size: pSm.ProductSize(
                id: pItem.productStock?.size?.id,
                name: pItem.productStock?.size?.name,
              ),
              weight: pWm.Weight(
                id: pItem.productStock?.weight?.id,
                name: pItem.productStock?.weight?.name,
              ),
              capacity: pCpm.Capacity(
                id: pItem.productStock?.capacity?.id,
                name: pItem.productStock?.capacity?.name,
              ),
              type: pTm.Types(
                id: pItem.productStock?.type?.id,
                name: pItem.productStock?.type?.name,
              ),
              purchasePrice: pItem.purchasePrice,
              salePrice: _partyType == "3"
                  ? pItem.salePrice
                  : pItem.productStock?.salePrice,
              dealerPrice: _partyType == "2"
                  ? pItem.salePrice
                  : pItem.productStock?.dealerPrice,
              wholesalePrice: _partyType == "4"
                  ? pItem.salePrice
                  : pItem.productStock?.wholesalePrice,
              discountType: pItem.productStock?.discountType,
              discount: pItem.productStock?.discount,
              quantity: pItem.quantity,
              freeQuantity: pItem.freeQuantity,
              serialNo: pItem.serialNo,
              freeSerialNo: pItem.freeSerialNo,
              lowQuantity: pItem.productStock?.lowQuantity,
              warehouse: _warehouse,
            );
            _variationList.add(_variation);
          }

          String? _warehouseName;
          if (pItem.warehouseId != null) {
            warehouseRepo.getWarehouseList().then(
                  (_) => _warehouseName = warehouseRepo.warehouseList
                      .firstWhereOrNull((_w) => _w.id == pItem.warehouseId)
                      ?.name,
                );
          }

          final _isPercentDiscount = pItem.discountType == "Percentage";
          num _cashDiscount = 0;
          num _percentDiscount = 0;
          if (_isPercentDiscount) {
            _percentDiscount = pItem.discount ?? 0;
            _cashDiscount = _calculateDiscount(
              basePrice: pItem.productStock?.salePrice ?? 0,
              value: _percentDiscount,
              isPercent: true,
            );
          } else {
            _cashDiscount = pItem.discount ?? 0;
            _percentDiscount = _calculateDiscount(
              basePrice: pItem.productStock?.salePrice ?? 0,
              value: _percentDiscount,
            );
          }

          List<String>? _prevSerial = [
            ...(_returnedItem?.serialNo ?? []),
            ...(pItem.serialNo ?? []),
          ];

          List<String>? _prevFreeSerial = [
            ...(_returnedItem?.freeSerialNo ?? []),
            ...(pItem.freeSerialNo ?? []),
          ];
          List<String>? _selectedSerial = [
            ...(_returnedItem?.serialNo ?? []),
          ];

          List<String>? _selectedFreeSerial = [
            ...(_returnedItem?.freeSerialNo ?? []),
          ];

          num _pQty = (pItem.quantity ?? 0) + (_returnedItem?.quantity ?? 0);
          num _pFQty =
              (pItem.freeQuantity ?? 0) + (_returnedItem?.freeQuantity ?? 0);

          final _retrivedItem = TransactionableProduct(
            productId: pItem.productId!.toString(),
            productName: pItem.productStock?.product?.name ?? 'N/A',
            purchasePrice: pItem.purchasePrice ?? 0,
            salePrice: (_partyType == "3"
                    ? pItem.salePrice
                    : pItem.productStock?.salePrice) ??
                0,
            wholesalePrice: (_partyType == "4"
                    ? pItem.salePrice
                    : pItem.productStock?.wholesalePrice) ??
                0,
            dealerPrice: (_partyType == "2"
                    ? pItem.salePrice
                    : pItem.productStock?.dealerPrice) ??
                0,
            productType: _isVariation
                ? TransactionableProductType.VARIATION
                : TransactionableProductType.STANDARD,
            stockCode: pItem.stockCode,
            quantity: _returnedItem?.quantity ?? 0,
            freeQuantity: _returnedItem?.freeQuantity ?? 0,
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
              id: pItem.productStock?.product?.unitId,
              // name: sItem.productStock?.product?.unit?.name,
            ),
            warehouseId: pItem.productStock?.warehouseId,
            warehouseName: _warehouseName,
            variation: _variationList,
          );

          addedItems.add(_retrivedItem);
        },
      );
    }

    //Return Date
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());

    invoiceTotalAmount(_data.purchase?.grandTotal ?? 0);
    invoicePaidAmount(_data.purchase?.paidAmount ?? 0);
    invoiceDueAmount(_data.purchase?.dueAmount ?? 0);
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

  Future<void> handleAddReturnPurchase() async {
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
        message: LangKeys.someThingWentWrongPleaseTryAgain.tr,
      );
    }

    int _statusCode = _result['statusCode'];

    if (_statusCode >= 200 && _statusCode <= 299) {
      await _updateDependency();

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

  Future<void> handleEditReturnPurchase() async {
    if (invoiceParty == null || userInfoRepo.userInfo == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await purchaseRepo.updatePurchaseReturn(
        returnId: _returnId!,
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
        message: LangKeys.someThingWentWrongPleaseTryAgain.tr,
      );
    }

    int _statusCode = _result['statusCode'];

    if (_statusCode >= 200 && _statusCode <= 299) {
      await _updateDependency();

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
  //-------------------------Return Submit-------------------------//

  Future<void> _updateDependency() async {
    if (Get.isRegistered<PurchaseListController>()) {
      await Future.sync(
        () => Get.find<PurchaseListController>().pagingController.refresh(),
      );
    } else {
      await Future.sync(
        () => Get.put<PurchaseListController>(PurchaseListController())
            .pagingController
            .refresh(),
      );
    }
    if (Get.isRegistered<ReturnListController>()) {
      await Future.sync(
        () => Get.find<ReturnListController>().returnPurchasePaging.refresh(),
      );
    } else {
      await Future.sync(
        () => Get.put<ReturnListController>(ReturnListController())
            .returnPurchasePaging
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
      await _setPurchaseInvoiceData().then((_) => update());
    }

    super.onInit();
  }
}
