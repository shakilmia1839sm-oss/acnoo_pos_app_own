import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/sales/sale/sales_list_model.dart' as slm;
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/purchase/purchase_list_model.dart' as plm;
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';

import '../../../../../data/products/warehouse/warehouse_model.dart' as wm;
import '../../../../../data/products/products/products_model.dart' as pm;
import '../../../../../data/products/colors/colors_model.dart' as pCm;
import '../../../../../data/products/sizes/sizes_model.dart' as pSm;
import '../../../../../data/products/weight/weights_mode.dart' as pWm;
import '../../../../../data/products/capacity/capacities_model.dart' as pCpm;
import '../../../../../data/products/types/types_model.dart' as pTm;
import '../../../../../widgets/common_widgets.dart';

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

  //-------------------------Invoice Data Retrival-------------------------//
  RxList<TransactionableProduct> addedItems = <TransactionableProduct>[].obs;
  List<TransactionableProduct> _refItems = <TransactionableProduct>[];

  slm.SaleData? saleInvoice;
  plm.PurchaseData? purchaseInvoice;
  plm.Party? invoiceParty;
  int? _invoicePaymentType;

  Future<void> _getInvoiceData() async {
    final _data = Get.arguments?['returnData'];
    if (_data == null) return;

    if (_data is slm.SaleData) {
      saleInvoice = _data;
    } else if (_data is plm.PurchaseData) {
      purchaseInvoice = _data;
    }
  }

  Future<void> _setInvoiceData() async {
    String? _invoiceNumber;
    if (saleInvoice != null) {
      invoiceParty = plm.Party.fromJson(saleInvoice!.party!.toJson());

      await _retriveAddedItems(saleData: saleInvoice);

      if ((saleInvoice?.prefix != null && saleInvoice!.prefix!.isNotEmpty) &&
          (saleInvoice?.invoice != null && saleInvoice!.invoice!.isNotEmpty)) {
        _invoiceNumber = saleInvoice!.prefix! + saleInvoice!.invoice!;
      }
    } else if (purchaseInvoice != null) {
      invoiceParty = purchaseInvoice?.party;

      await _retriveAddedItems(purchaseData: purchaseInvoice);

      if ((purchaseInvoice?.prefix != null &&
              purchaseInvoice!.prefix!.isNotEmpty) &&
          (purchaseInvoice?.invoice != null &&
              purchaseInvoice!.invoice!.isNotEmpty)) {
        _invoiceNumber = purchaseInvoice!.prefix! + purchaseInvoice!.invoice!;
      }
    }

    // Invoice Number
    invoiceNumberController.text = _invoiceNumber ?? '';

    //Return Date
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());

    // Party Name
    partyNameController.text = invoiceParty?.name ?? '';

    invoiceTotalAmount(saleInvoice?.grandTotal ?? purchaseInvoice?.grandTotal);
    invoicePaidAmount(saleInvoice?.paidAmount ?? purchaseInvoice?.paidAmount);
    invoiceDueAmount(saleInvoice?.dueAmount ?? purchaseInvoice?.dueAmount);
  }

  Future<void> _retriveAddedItems({
    slm.SaleData? saleData,
    plm.PurchaseData? purchaseData,
  }) async {
    if (saleData == null && purchaseData == null) return;
    addedItems.clear();

    final _returnData = saleData ?? purchaseData;
    if (_returnData != null && _returnData is slm.SaleData) {
      _invoicePaymentType = _returnData.paymentTypeId;

      for (final _saleItem in _returnData.saleDetails!) {
        final bool _isVariation =
            (_saleItem.variation != null && _saleItem.variation!.isNotEmpty);

        List<pm.CustomVariation> _variationList = [];
        if (_isVariation) {
          wm.Warehouse? _warehouse;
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
            purchasePrice: _saleItem.purchasePrice,
            salePrice: _returnData.party?.partyType == "3"
                ? _saleItem.salePrice
                : _saleItem.productStock?.salePrice,
            dealerPrice: _returnData.party?.partyType == "2"
                ? _saleItem.salePrice
                : _saleItem.productStock?.dealerPrice,
            wholesalePrice: _returnData.party?.partyType == "4"
                ? _saleItem.salePrice
                : _saleItem.productStock?.wholesalePrice,
            discountType: _saleItem.productStock?.discountType,
            discount: _saleItem.productStock?.discount,
            quantity: _saleItem.productStock?.quantity,
            freeQuantity: _saleItem.productStock?.freeQuantity,
            serialNo: _saleItem.productStock?.serialNo,
            freeSerialNo: _saleItem.productStock?.freeSerialNo,
            warehouse: _warehouse,
          );
          _variationList.add(_variation);
        }

        List<String>? _prevSerial = [];
        List<String>? _selectedSerial = [];
        List<String>? _prevFreeSerial = [];
        List<String>? _selectedFreeSerial = [];
        int _pQty = 0;
        int _pFQty = 0;
        if ((_saleItem.saleFreeQuantity ?? 0) > 0) {
          _selectedSerial = [
            ...(_saleItem.serialNo ?? []),
            ...(_saleItem.saleFreeSerialNo ?? [])
          ];

          _pFQty = (_saleItem.saleFreeQuantity ?? 0) +
              (_saleItem.freeQuantity ?? 0) +
              (_saleItem.productStock?.freeQuantity ?? 0);
        } else {
          _selectedSerial = _saleItem.serialNo;
          _pFQty = (_saleItem.freeQuantity ?? 0) +
              (_saleItem.productStock?.freeQuantity ?? 0);
        }

        _prevSerial = [
          ...(_saleItem.productStock?.serialNo ?? []),
          ...(_saleItem.serialNo ?? [])
        ];
        _prevFreeSerial = [
          ...(_saleItem.productStock?.freeSerialNo ?? []),
          ...(_saleItem.freeSerialNo ?? []),
          ...(_saleItem.saleFreeSerialNo ?? []),
        ];

        _selectedFreeSerial = _saleItem.freeSerialNo;
        _pQty =
            (_saleItem.quantity ?? 0) + (_saleItem.productStock?.quantity ?? 0);

        String? _warehouseName;
        if (_saleItem.warehouseId != null) {
          await warehouseRepo.getWarehouseList().then(
                (_) => _warehouseName = warehouseRepo.warehouseList
                    .firstWhereOrNull((_w) => _w.id == _saleItem.warehouseId)
                    ?.name,
              );
        }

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

        final _retrivedItem = TransactionableProduct(
          productId: _saleItem.productId!.toString(),
          productName: _saleItem.productStock?.product?.name ?? '',
          purchasePrice: _saleItem.purchasePrice ?? 0,
          salePrice: (_returnData.party?.partyType == "3"
                  ? _saleItem.salePrice
                  : _saleItem.productStock?.salePrice) ??
              0,
          wholesalePrice: (_returnData.party?.partyType == "4"
                  ? _saleItem.salePrice
                  : _saleItem.productStock?.wholesalePrice) ??
              0,
          dealerPrice: (_returnData.party?.partyType == "2"
                  ? _saleItem.salePrice
                  : _saleItem.productStock?.dealerPrice) ??
              0,
          productType: _isVariation
              ? TransactionableProductType.VARIATION
              : TransactionableProductType.STANDARD,
          stockCode: _saleItem.stockCode,
          quantity: _saleItem.quantity ?? 0,
          serialNo: _prevSerial,
          selectedSerialNo: _selectedSerial,
          freeQuantity: _saleItem.freeQuantity ?? 0,
          freeSerialNo: _prevFreeSerial,
          selectedfreeSerialNo: _selectedFreeSerial,
          productQuantity: _pQty,
          productFreeQuantity: _pFQty,
          discount: _cashDiscount,
          discountInPercent: _percentDiscount,
          isPercentDiscount: _isPercentDiscount,
          unit: pm.Brand(
            id: _saleItem.productStock?.product?.unit?.id,
            name: _saleItem.productStock?.product?.unit?.name,
          ),
          warehouseId: _saleItem.productStock?.warehouseId,
          warehouseName: _warehouseName,
          variation: _variationList,
        );

        _refItems.add(_retrivedItem);
        addedItems.add(
          _retrivedItem.copyWith(
            quantity: 0,
            serialNo: _saleItem.serialNo,
            selectedSerialNo: [],
            freeQuantity: _saleItem.freeQuantity,
            freeSerialNo: _saleItem.saleFreeSerialNo,
            selectedfreeSerialNo: [],
            productQuantity:
                ((_saleItem.quantity ?? 0) + (_saleItem.saleFreeQuantity ?? 0)),
            productFreeQuantity: _saleItem.saleFreeQuantity,
          ),
        );
      }
    }
    /*
    else if (_returnData != null && _returnData is plm.PurchaseData) {
      _invoicePaymentType = _returnData.paymentTypeId;

      for (final _purchaseItem in _returnData.purchaseDetails!) {
        final bool _isVariation = (_purchaseItem.variation != null &&
            _purchaseItem.variation!.isNotEmpty);

        List<pm.CustomVariation> _variationList = [];
        if (_isVariation) {
          wm.Warehouse? _warehouse;
          if (_purchaseItem.product?.productStocks?. != null) {
            await warehouseRepo.getWarehouseList().then(
                  (_) =>
                      _warehouse = warehouseRepo.warehouseList.firstWhereOrNull(
                    (element) =>
                        element.id == _purchaseItem.productStock?.warehouseId,
                  ),
                );
          }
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
            purchasePrice: _purchaseItem.purchasePrice,
            salePrice: _returnData.party?.partyType == "3"
                ? _purchaseItem.salePrice
                : _purchaseItem.productStock?.salePrice,
            dealerPrice: _returnData.party?.partyType == "2"
                ? _purchaseItem.salePrice
                : _purchaseItem.productStock?.dealerPrice,
            wholesalePrice: _returnData.party?.partyType == "4"
                ? _purchaseItem.salePrice
                : _purchaseItem.productStock?.wholesalePrice,
            discountType: _purchaseItem.productStock?.discountType,
            discount: _purchaseItem.productStock?.discount,
            quantity: _purchaseItem.productStock?.quantity,
            freeQuantity: _purchaseItem.productStock?.freeQuantity,
            serialNo: _purchaseItem.productStock?.serialNo,
            freeSerialNo: _purchaseItem.productStock?.freeSerialNo,
            warehouse: _warehouse,
          );
          _variationList.add(_variation);
        }

        List<String>? _prevSerial = [];
        List<String>? _selectedSerial = [];
        List<String>? _prevFreeSerial = [];
        List<String>? _selectedFreeSerial = [];
        int _pQty = 0;
        int _pFQty = 0;
        if ((_purchaseItem.saleFreeQuantity ?? 0) > 0) {
          _selectedSerial = [
            ...(_purchaseItem.serialNo ?? []),
            ...(_purchaseItem.saleFreeSerialNo ?? [])
          ];

          _pFQty = (_purchaseItem.saleFreeQuantity ?? 0) +
              (_purchaseItem.freeQuantity ?? 0) +
              (_purchaseItem.productStock?.freeQuantity ?? 0);
        } else {
          _selectedSerial = _purchaseItem.serialNo;
          _pFQty = (_purchaseItem.freeQuantity ?? 0) +
              (_purchaseItem.productStock?.freeQuantity ?? 0);
        }

        _prevSerial = [
          ...(_purchaseItem.productStock?.serialNo ?? []),
          ...(_purchaseItem.serialNo ?? [])
        ];
        _prevFreeSerial = [
          ...(_purchaseItem.productStock?.freeSerialNo ?? []),
          ...(_purchaseItem.freeSerialNo ?? []),
          ...(_purchaseItem.saleFreeSerialNo ?? []),
        ];

        _selectedFreeSerial = _purchaseItem.freeSerialNo;
        _pQty = (_purchaseItem.quantity ?? 0) +
            (_purchaseItem.productStock?.quantity ?? 0);

        String? _warehouseName;
        if (_purchaseItem.warehouseId != null) {
          await warehouseRepo.getWarehouseList().then(
                (_) => _warehouseName = warehouseRepo.warehouseList
                    .firstWhereOrNull(
                        (_w) => _w.id == _purchaseItem.warehouseId)
                    ?.name,
              );
        }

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

        final _retrivedItem = TransactionableProduct(
          productId: _purchaseItem.productId!.toString(),
          productName: _purchaseItem.productStock?.product?.name ?? '',
          purchasePrice: _purchaseItem.purchasePrice ?? 0,
          salePrice: (_returnData.party?.partyType == "3"
                  ? _purchaseItem.salePrice
                  : _purchaseItem.productStock?.salePrice) ??
              0,
          wholesalePrice: (_returnData.party?.partyType == "4"
                  ? _purchaseItem.salePrice
                  : _purchaseItem.productStock?.wholesalePrice) ??
              0,
          dealerPrice: (_returnData.party?.partyType == "2"
                  ? _purchaseItem.salePrice
                  : _purchaseItem.productStock?.dealerPrice) ??
              0,
          productType: _isVariation
              ? TransactionableProductType.VARIATION
              : TransactionableProductType.STANDARD,
          stockCode: _purchaseItem.stockCode,
          quantity: _purchaseItem.quantity ?? 0,
          serialNo: _prevSerial,
          selectedSerialNo: _selectedSerial,
          freeQuantity: _purchaseItem.freeQuantity ?? 0,
          freeSerialNo: _prevFreeSerial,
          selectedfreeSerialNo: _selectedFreeSerial,
          productQuantity: _pQty,
          productFreeQuantity: _pFQty,
          discount: _cashDiscount,
          discountInPercent: _percentDiscount,
          isPercentDiscount: _isPercentDiscount,
          unit: pm.Brand(
            id: _purchaseItem.productStock?.product?.unit?.id,
            name: _purchaseItem.productStock?.product?.unit?.name,
          ),
          warehouseId: _purchaseItem.productStock?.warehouseId,
          warehouseName: _warehouseName,
          variation: _variationList,
        );

        _refItems.add(_retrivedItem);
        addedItems.add(
          _retrivedItem.copyWith(
            quantity: 0,
            serialNo: _purchaseItem.serialNo,
            selectedSerialNo: [],
            freeQuantity: _purchaseItem.freeQuantity,
            freeSerialNo: _purchaseItem.saleFreeSerialNo,
            selectedfreeSerialNo: [],
            productQuantity: ((_purchaseItem.quantity ?? 0) +
                (_purchaseItem.saleFreeQuantity ?? 0)),
            productFreeQuantity: _purchaseItem.saleFreeQuantity,
          ),
        );
      }
    }
    */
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

  //---------------Check If Edit Mode---------------//
  bool isEditMode = false;
  //---------------Check If Edit Mode---------------//

  //-------------------------Invoice Data Retrival-------------------------//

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

  Future<void> handleReturnSale() async {
    if (saleInvoice == null || userInfoRepo.userInfo == null) return;

    final _result = await Get.showOverlay(
      asyncFunction: () async => await salesRepo.addSaleReturn(
        saleId: saleInvoice!.id!,
        partyId: saleInvoice!.partyId,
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
        message: 'Something went wrong!, please try again.',
      );
    }

    int _statusCode = _result['statusCode'];

    if (_statusCode >= 200 && _statusCode <= 299) {
      salesRepo.items.clear();
      productRepo.updateProductList();
      partiesRepo.updatePartiesList();

      final _saleInvoiceJson = _result['message']?['data']?['sale'];
      // SaleData? saleInvoiceModel = SaleData.fromJson(_saleInvoiceJson);
      // Get.offNamed(
      //   '/invoice-print-setting',
      //   arguments: {'invoiceData': saleInvoiceModel},
      // );
    } else {
      return showScaffoldToast(
        context: Get.context!,
        message: _result["message"]?["message"]?.toString() ?? 'Unknown error',
      );
    }
  }
  //-------------------------Return Submit-------------------------//

  @override
  void onInit() async {
    await _getInvoiceData()
        .then((_) async => await _setInvoiceData())
        .then((_) => update());
    super.onInit();
  }
}
