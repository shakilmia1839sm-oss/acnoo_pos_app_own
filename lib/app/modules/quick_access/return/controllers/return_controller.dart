import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../data/business/sales/sale/sales_list_model.dart' as slm;
import '../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../data/products/products/products_repo.dart';
import '../../../../data/products/products/transactionable_product_model.dart';
import '../../../../data/products/purchase/purchase_list_model.dart' as plm;
import '../../../../data/user_info/user_info_repo.dart';
import '../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../shared_controller/image_picker_controller.dart';

import '../../../../data/products/warehouse/warehouse_model.dart' as wm;
import '../../../../data/products/products/products_model.dart' as pm;
import '../../../../data/products/colors/colors_model.dart' as pCm;
import '../../../../data/products/sizes/sizes_model.dart' as pSm;
import '../../../../data/products/weight/weights_mode.dart' as pWm;
import '../../../../data/products/capacity/capacities_model.dart' as pCpm;
import '../../../../data/products/types/types_model.dart' as pTm;

class ReturnController extends GetxController {
  //--------API Repos---------//
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final productRepo = ProductRepoSingleton.instance;
  final salesRepo = SalesRepoSingleton.instance;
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
  List<TransactionableProduct> refItems = <TransactionableProduct>[];
  List<TransactionableProduct> returnItems = <TransactionableProduct>[];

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
    refItems.clear();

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
        _prevSerial.addAll([
          ...(_saleItem.productStock?.serialNo ?? []),
          ...(_saleItem.serialNo ?? [])
        ]);
        _prevFreeSerial.addAll([
          ...(_saleItem.productStock?.freeSerialNo ?? []),
          ...(_saleItem.freeSerialNo ?? []),
          ...(_saleItem.saleFreeSerialNo ?? []),
        ]);

        _selectedFreeSerial = _saleItem.freeSerialNo;
        _pQty =
            (_saleItem.quantity ?? 0) + (_saleItem.productStock?.quantity ?? 0);

        String? _warehouseName;
        if (_saleItem.warehouseId != null) {
          await warehouseRepo.getWarehouseList().then(
                (_) => _warehouseName = warehouseRepo.warehouseList
                    .firstWhereOrNull(
                        (element) => element.id == _saleItem.warehouseId)
                    ?.name,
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
          discount: _saleItem.discount,
          discountInPercent: _saleItem.productStock?.discountPercent,
          isPercentDiscount:
              _saleItem.discountType?.trim().toLowerCase() != 'fixed',
          unit: pm.Brand(
            id: _saleItem.productStock?.product?.unit?.id,
            name: _saleItem.productStock?.product?.unit?.name,
          ),
          warehouseId: _saleItem.productStock?.warehouseId,
          warehouseName: _warehouseName,
          variation: _variationList,
        );

        addedItems.add(
          _retrivedItem.copyWith(
            quantity: 0,
            serialNo: [],
            freeQuantity: 0,
            freeSerialNo: [],
          ),
        );

        refItems.add(_retrivedItem);
      }
    }
  }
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
  //-------------------------Return Submit-------------------------//

  @override
  void onInit() async {
    await _getInvoiceData()
        .then((_) async => await _setInvoiceData())
        .then((_) => update());
    super.onInit();
  }
}
