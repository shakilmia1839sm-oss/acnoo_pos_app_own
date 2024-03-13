import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/parties/parties_model.dart'
    as partiesModel;
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/sales/payment_type/payment_type_model.dart'
    as paymentType;
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/business/sales/payment_type/payment_type_repo.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/purchase/purchase_list_model.dart' as pLm;
import '../../../../../data/products/purchase/purchase_repo.dart';
import '../../../../../data/products/units/units_repo.dart';
import '../../../../../data/products/warehouse/warehouse_model.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/user_info/bank_accounts/banks_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';

import '../../../../../data/products/products/products_model.dart' as pdm;
import '../../../../../data/products/colors/colors_model.dart' as pdc;
import '../../../../../data/products/sizes/sizes_model.dart' as pds;
import '../../../../../data/products/weight/weights_mode.dart' as pdw;
import '../../../../../data/products/capacity/capacities_model.dart' as pdcp;
import '../../../../../data/products/types/types_model.dart' as pdT;

class AddPurchaseController extends GetxController {
  //-----------Add Purchase Drawer Key----------//
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  //-----------Add Purchase Drawer Key----------//

  //-------------Purchase Drawer Settings--------------//
  final businessSettings = Get.find<BusinessSettingsRepository>();
  Map<String, Map<String, bool>> drawerSettings = {};

  Future<void> handleSavingSettings({
    required bool isOpened,
    Function(String error)? onError,
  }) async {
    if (!isOpened) {
      try {
        String? _savedSettings = await businessSettings.updateBusinessSettings(
          settingsType: ABSettingsType.PURCHASE,
          settings: drawerSettings,
        );

        if (_savedSettings != null) {
          await onError?.call(_savedSettings);
        }
      } catch (error) {
        await onError?.call(
          'An unexpected error occurred while saving settings.',
        );
      }
    }
  }
  //-------------Purchase Drawer Settings--------------//

  //-----------Api Repos------------//
  final partiesRepo = PartiesRepoSingleton.instance;
  final productRepo = ProductRepoSingleton.instance;
  final purchaseRepo = PurchaseRepoSingleton.instance;
  final paymentTypeRepo = PaymentTypesRepoSingleton.instance;
  final bankRepo = BanksRepoSingleton.instance;
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final unitRepo = UnitRepositorySingleton.instance;
  final warehouseRepo = WarehouseRepoSingleton.instance;
  //-----------Api Repos------------//

  //--------Get API Data---------//
  RxBool isLoading = false.obs;
  Future<void> getAPIData() async {
    isLoading(true);
    bool complete = await paymentTypeRepo.getPaymentTypes();
    complete ? isLoading(false) : isLoading(true);
    purchaseRepo.getPurchaseData();
    bankRepo.getBankList();
  }
  //--------Get API Data---------//

  //-----------Image Picker Functions----------//
  final imagePickerController =
      Get.put<AcnooImagePickerController>(AcnooImagePickerController());
  Rx<File?> image = Rx<File?>(null);
  void pickImage(bool isCamera) async {
    final tempImage = isCamera
        ? await imagePickerController.cameraImage()
        : await imagePickerController.galleryImage();

    if (tempImage != null) {
      image(tempImage);
      update();
    }
  }
  //-----------Image Picker Functions----------//

  //-----------Purchase Editing Functions----------//
  bool isEditMode = false;
  pLm.PurchaseData? editPurchaseValue;

  Future<void> checkIfEditMode(bool mode) async {
    if (mode) {
      // If in edit mode, try to get the value associated with the key
      var argumentValue = Get.arguments?["editPurchaseValue"];

      // Check if the argumentValue is not null and is of type Product
      if (argumentValue != null && argumentValue is pLm.PurchaseData) {
        editPurchaseValue = argumentValue;

        //Change Party Data based
        selectedParty(
          partiesRepo.partiesList.firstWhereOrNull(
              (element) => element?.id == editPurchaseValue?.partyId),
        );
        partyListController.text = editPurchaseValue?.party?.name ?? '';

        // Set Basic Info
        invoiceNoController.text = editPurchaseValue?.invoice ?? '';

        dateController.text = editPurchaseValue?.purchaseDate != null
            ? DateFormat("dd/MM/yyyy").format(editPurchaseValue!.purchaseDate!)
            : '';

        // var warehouse = warehouseRepo.warehouseList.firstWhereOrNull(
        //     (element) => element.id == editPurchaseValue?.warehouse);
        // if (warehouse != null) {
        //   selectedWarehouse(warehouse);
        // }

        //purchase Amounts
        totalAmount = editPurchaseValue?.totalAmount ?? 0;
        paidAmount = editPurchaseValue?.paidAmount ?? 0;
        receivedAmountController.text =
            (editPurchaseValue?.paidAmount ?? 0).toString();
        dueAmount = editPurchaseValue?.dueAmount ?? 0;
        isReceived(
          editPurchaseValue?.paidAmount == editPurchaseValue?.totalAmount,
        );

        //Retrive Added Items
        for (final purchase in editPurchaseValue!.purchaseDetails!) {
          final bool _isVariation =
              !(purchase.variation == null || purchase.variation!.isEmpty);

          List<pdm.CustomVariation> _variationList = [];
          if (_isVariation) {
            for (final _v in purchase.variation!) {
              final _variation = pdm.CustomVariation(
                id: _v.id,
                color: pdc.ProductColor(id: _v.colorId),
                size: pds.ProductSize(id: _v.sizeId),
                weight: pdw.Weight(id: _v.weightId),
                capacity: pdcp.Capacity(id: _v.capacityId),
                type: pdT.Types(id: _v.typeId),
                quantity: _v.quantity ?? 0,
                serialNo: _v.serialNo,
              );
              _variationList.add(_variation);
            }
          }

          List<String>? _prevSerial = [];
          List<String>? _selectedSerial = [];

          if (!_isVariation) {
            _prevSerial = purchase.product?.serialNo;
            _selectedSerial = purchase.serialNo;
          } else {
            final _pVS = purchase.product?.productStocks?.firstWhereOrNull(
              (prevData) => _variationList.any(
                (currData) {
                  return prevData.colorId == currData.color?.id &&
                      prevData.sizeId == currData.size?.id &&
                      prevData.weightId == currData.weight?.id &&
                      prevData.capacityId == currData.capacity?.id &&
                      prevData.typeId == currData.type?.id;
                },
              ),
            );
            _prevSerial.addAll(_pVS?.serialNo ?? []);
            final _sVS = purchase.variation?.firstWhereOrNull(
              (prevData) => _variationList.any((currData) {
                return prevData.colorId == currData.color?.id &&
                    prevData.sizeId == currData.size?.id &&
                    prevData.weightId == currData.weight?.id &&
                    prevData.capacityId == currData.capacity?.id &&
                    prevData.typeId == currData.type?.id;
              }),
            );

            _selectedSerial.addAll(_sVS?.serialNo ?? []);
          }

          final _nP = TransactionableProduct(
            productId: "${purchase.product?.id ?? 0}",
            productName: purchase.product?.name ?? '',
            quantity: purchase.quantity ?? 0,
            freeQuantity: purchase.freeQuantity ?? 0,
            purchasePrice: purchase.purchasePrice ?? 0,
            salePrice: purchase.salePrice ?? 0,
            wholesalePrice: purchase.wholesalePrice ?? 0,
            dealerPrice: purchase.dealerPrice ?? 0,
            productType: _isVariation
                ? TransactionableProductType.STANDARD
                : TransactionableProductType.VARIATION,
            serialNo: _prevSerial,
            selectedSerialNo: _selectedSerial,
            discountInPercent: purchase.product?.discountPercent,
            unit: null,
            warehouseId: purchase.warehouseId,
            warehouseName: purchase.warehouse?.name,
            variation: _variationList,
          );
          purchaseRepo.items.add(_nP);
        }

        //Discount & VAT
        discountInPercentController.text =
            (editPurchaseValue?.discountPercent ?? 0).toString();
        discountInCashController.text =
            (editPurchaseValue?.discount ?? 0).toString();

        vatInPercentController.text =
            (editPurchaseValue?.vatPercent ?? 0).toString();
        vatInCashController.text = (editPurchaseValue?.vat ?? 0).toString();
        handleUpdatingValues(
          receivedAmount: editPurchaseValue?.paidAmount?.toString() ?? "0",
          isPercentDiscount: true,
          isPercentTax: true,
        );

        //Payment Type Fields
        selectedPaymentType(
          paymentTypeRepo.paymentTypes.firstWhere(
            (element) => element.id == editPurchaseValue?.paymentTypeId,
          ),
        );

        /* switch (selectedPaymentType) {
          //Loan Sale
        } */
      }
    }
  }
  //-----------Purchase Editing Functions----------//

  //-------------Add Purchase Form Field Controlelrs--------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  //------Basic Info------//
  final TextEditingController invoiceNoController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController partyListController = TextEditingController();
  //------Basic Info------//

  //------Purchase Amounts------//
  final TextEditingController discountInPercentController =
      TextEditingController();
  final TextEditingController discountInCashController =
      TextEditingController();

  final TextEditingController vatInPercentController = TextEditingController();
  final TextEditingController vatInCashController = TextEditingController();

  final TextEditingController receivedAmountController =
      TextEditingController();
  //------Purchase Amounts------//

  //------Bank Payment Info------//
  //TODO:Fix Bank Payment after api upgrade
  final TextEditingController bankNameController = TextEditingController();
  final TextEditingController bankAccountNumberController =
      TextEditingController();
  //------Bank Payment Info------//

  //------Cheque Payment Info------//
  final TextEditingController chequeNumberController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  //------Cheque Payment Info------//

  //------Bank & Mobile banking Payment Info------//
  late final TextEditingController bankTransactionIDController =
      TextEditingController();

  late final TextEditingController mobileBankTransactionIDController =
      TextEditingController();
  //------Bank & Mobile banking Payment Info------//

  final TextEditingController dueDateController = TextEditingController();
  final TextEditingController installmentStartDate = TextEditingController();

  //-------------Add Purchase Form Field Controlelrs--------------//

  //--------Get Supplier's List---------//
  RxList<partiesModel.Party?> supplierList = RxList<partiesModel.Party?>([]);
  List<partiesModel.Party?> handleSearch({required String query}) {
    String _trimmedQuery = query.trim().toLowerCase();
    var _targetList = partiesRepo.partiesList.where((p) => p?.partyType == '1');

    var _foundList = _targetList.where((element) {
      var _foundParty =
          (element?.name?.trim().toLowerCase().contains(_trimmedQuery) ??
                  false) ||
              (element?.phone?.trim().toLowerCase().contains(_trimmedQuery) ??
                  false) ||
              (element?.email?.trim().toLowerCase().contains(_trimmedQuery) ??
                  false);

      return _foundParty;
    }).toList();

    return _foundList;
  }

  void updateSupplierList() {
    supplierList(
      partiesRepo.partiesList.where((p) => p?.partyType == "1").toList(),
    );
  }

  //--------Get Supplier's List---------//

  //-----------Selected Option-------------//
  Rx<partiesModel.Party?> selectedParty = Rx<partiesModel.Party?>(null);
  RxList<TransactionableProduct> selectedProducts =
      <TransactionableProduct>[].obs;
  Rx<paymentType.PaymentType?> selectedPaymentType =
      Rx<paymentType.PaymentType?>(null);
  Rx<Warehouse?> selectedWarehouse = Rx<Warehouse?>(null);
  int? selectedBank;
  int? selectedMobileBank;

  //if Received
  RxBool isReceived = false.obs;
  //-----------Selected Option-------------//

  //---------Amount Calculations----------//
  num subtotalAmount = 0.00;
  num discountAmount = 0.00;
  num totalAmount = 0.0;
  num vatAmount = 0.0;
  num grandTotal = 0.00;
  num paidAmount = 0.00;
  num dueAmount = 0.0;

  void handleUpdatingValues({
    required String receivedAmount,
    bool isPercentDiscount = false,
    bool isPercentTax = false,
  }) {
    num _receivedAmount = num.tryParse(receivedAmount.removeComma) ?? 0;
    num _subtotal = calculateSubtotalAmount();
    num _discountAmount = handleDiscountAmount(
      subtotal: _subtotal,
      isPercent: isPercentDiscount,
    );
    num _totalAmount = calculateTotalAmount(
      subtotal: _subtotal,
      discount: _discountAmount,
    );

    num _vatAmount = handleVatAmount(
      subTotal: _subtotal,
      isPercent: isPercentTax,
    );

    num _grandTotal =
        calculateGrandTotalAmount(discount: _discountAmount, vat: _vatAmount);

    num _dueAmount = calculateDueAmount(
        receivedAmount: _receivedAmount, grandTtl: _grandTotal);

    subtotalAmount = _subtotal;
    discountAmount = _discountAmount;
    totalAmount = _totalAmount;
    vatAmount = _vatAmount;
    grandTotal = _grandTotal;
    paidAmount = _receivedAmount;
    dueAmount = _dueAmount;
  }

  //-----Calculate Subtotal-----//
  num calculateSubtotalAmount() {
    num _subtotalAmount = selectedProducts.fold(0, (previousValue, element) {
      num _purchasePrice = element.purchasePrice;
      num _quantity = element.quantity;
      return previousValue + (_purchasePrice * _quantity);
    });
    subtotalAmount = _subtotalAmount;
    return _subtotalAmount;
  }
  //-----Calculate Subtotal-----//

  //-----Calculate Item Qty-----//
  int calculateTotalQty() {
    return selectedProducts.fold(
      0,
      (previousValue, element) => previousValue + element.quantity.toInt(),
    );
  }
  //-----Calculate Item Qty-----//

  //-----Calculate Discount Amount-----//
  num handleDiscountAmount({
    bool isPercent = false,
    required num subtotal,
  }) {
    num _discountAmount = 0;
    if (isPercent) {
      num _percentDiscount =
          num.tryParse(discountInPercentController.text.removeComma) ?? 0;
      if (subtotal == 0) {
        _discountAmount = 0;
        discountInCashController.text = _discountAmount.addCommaSeparator;
        discountInPercentController.text = _discountAmount.toString();
      } else {
        num _discountInCash = (_percentDiscount * subtotal) / 100;
        discountInCashController.text =
            num.tryParse(_discountInCash.toStringAsFixed(2))
                    ?.addCommaSeparator ??
                '0';
        _discountAmount = _discountInCash;
      }
    } else {
      num _cashDiscount =
          num.tryParse(discountInCashController.text.removeComma) ?? 0;
      if (subtotal == 0) {
        _discountAmount = 0;
        discountInCashController.text = _discountAmount.addCommaSeparator;
        discountInPercentController.text = _discountAmount.toString();
      } else if (_cashDiscount > subtotal) {
        _discountAmount = 0;
        discountInCashController.clear();
        discountInPercentController.clear();
        showScaffoldToast(
          context: Get.context!,
          message: "Enter valid discount amount",
        );
      } else {
        num _discountInPercent = (_cashDiscount / subtotal) * 100;
        discountInPercentController.text =
            _discountInPercent.toStringAsFixed(2);
        _discountAmount = _cashDiscount;
      }
    }

    discountAmount = _discountAmount;
    return _discountAmount;
  }
  //-----Calculate Discount Amount-----//

  //-----Calculate Total Amount-----//
  num calculateTotalAmount({required num subtotal, required num discount}) {
    num _totalAmount = subtotalAmount - discountAmount;
    return _totalAmount;
  }
  //-----Calculate Total Amount-----//

  //-----Calculate VAT Amount-----//
  num handleVatAmount({bool isPercent = false, required num subTotal}) {
    num _totalVatAmount = 0;
    if (isPercent) {
      num _percentVAT = num.tryParse(vatInPercentController.text) ?? 0;
      if (subTotal == 0) {
        _totalVatAmount = 0;
        vatInCashController.text = _totalVatAmount.toString();
        vatInPercentController.text = _totalVatAmount.toString();
      } else {
        num _vatInCash = (_percentVAT * subTotal) / 100;
        vatInCashController.text = _vatInCash.toStringAsFixed(2);
        _totalVatAmount = _vatInCash;
      }
    } else {
      num _cashVAT = num.tryParse(vatInCashController.text) ?? 0;
      if (subTotal == 0) {
        _totalVatAmount = 0;
        vatInCashController.text = _totalVatAmount.toString();
        vatInPercentController.text = _totalVatAmount.toString();
      } else {
        num _vatInPercent = (_cashVAT / subTotal) * 100;
        vatInPercentController.text = _vatInPercent.toStringAsFixed(2);
        _totalVatAmount = _cashVAT;
      }
    }

    vatAmount = _totalVatAmount;
    return _totalVatAmount;
  }
  //-----Calculate VAT Amount-----//

  //-----Calculate Grand Total Amount-----//
  num calculateGrandTotalAmount({required num discount, required num vat}) {
    num _grandTotalAmount = (calculateSubtotalAmount() - discount) + vat;
    grandTotal = _grandTotalAmount;
    return _grandTotalAmount;
  }
  //-----Calculate Grand Total Amount-----//

  //-----Calculate Due Amount-----//
  num calculateDueAmount({required num receivedAmount, required num grandTtl}) {
    final num _dueAmount = grandTtl - receivedAmount;

    dueAmount = _dueAmount;

    return _dueAmount;
  }
  //-----Calculate Due Amount-----//
  //---------Amount Calculations----------//

  //---------Add Purchase Function----------//
  void handleAddPurchase({Widget? loadingWidget}) {
    Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await purchaseRepo.addPurchase(
          invoiceNumber: invoiceNoController.text,
          partyID: selectedParty.value!.id!,
          userID: userInfoRepo.userInfo!.id!,
          warehouseID: selectedWarehouse.value?.id,
          purchaseDate:
              dateController.text.addTimeWithDate(timeController.text),
          dueDate: dueDateController.text,
          items: purchaseRepo.items,

          //TODO:Fix GT Calculation
          totalAmount: subtotalAmount,
          grandTotalAmount: grandTotal,
          discountInPercent:
              num.tryParse(discountInPercentController.text) ?? 0,
          discountAmount: discountAmount,
          vatInPercent: num.tryParse(vatInPercentController.text) ?? 0,
          vatAmount: vatAmount,
          paidAmount: paidAmount,
          dueAmount: dueAmount,
          paymentTypeID: selectedPaymentType.value!.id,
          isAdjustment: 1,
          image: image.value,
          note: descriptionController.text,
        );

        if (result != null) {
          if (result['statusCode'] != 201) {
            showScaffoldToast(
              context: Get.context!,
              message:
                  result['message']?['message']?.toString() ?? 'Unknown Error',
            );
          } else {
            purchaseRepo.items.clear();
            purchaseRepo.updatePurchaseList();
            productRepo.updateProductList();
            partiesRepo.updatePartiesList();

            pLm.PurchaseData? _purchaseInvoiceData = pLm.PurchaseData.fromJson(
                result['message']?['data']?['purchase']);
            Get.offNamed(
              'invoice-print-setting',
              arguments: {'invoiceData': _purchaseInvoiceData},
            );
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }
  //---------Add Purchase Function----------//

  //---------Edit Purchase Function----------//
  void handleEditPurchase({Widget? loadingWidget}) {
    Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await purchaseRepo.updatePurchase(
          invoiceNumber: invoiceNoController.text,
          purchaseID: editPurchaseValue!.id!,
          partyID: selectedParty.value!.id!,
          userID: userInfoRepo.userInfo!.id!,
          warehouseID: selectedWarehouse.value?.id,
          purchaseDate:
              dateController.text.addTimeWithDate(timeController.text),
          dueDate: dueDateController.text,
          items: purchaseRepo.items,
          totalAmount: subtotalAmount,
          grandTotalAmount: grandTotal,
          discountInPercent:
              num.tryParse(discountInPercentController.text) ?? 0,
          vatInPercent: num.tryParse(vatInPercentController.text) ?? 0,
          vatAmount: vatAmount,
          discountAmount: discountAmount,
          paidAmount: paidAmount,
          dueAmount: dueAmount,
          paymentTypeID: selectedPaymentType.value!.id,
          isAdjustment: 1,
          image: image.value,
          note: descriptionController.text,
        );

        if (result != null) {
          if (result['statusCode'] != 200) {
            showScaffoldToast(
              context: Get.context!,
              message:
                  result['message']?['message']?.toString() ?? 'Unknown Error',
            );
          } else {
            purchaseRepo.items.clear();
            purchaseRepo.updatePurchaseList();
            productRepo.updateProductList();
            partiesRepo.updatePartiesList();

            pLm.PurchaseData? _purchaseInvoiceData = pLm.PurchaseData.fromJson(
                result['message']?['data']?['purchase']);
            Get.offNamed(
              'invoice-print-setting',
              arguments: {'invoiceData': _purchaseInvoiceData},
            );
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }
  //---------Edit Purchase Function----------//

  @override
  void onInit() async {
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());
    isEditMode = Get.arguments['isEditMode'] ?? false;
    //--------Purchase Drawer Settings--------//
    businessSettings.cloudSettings?.purchaseSettings
        ?.toJson()
        .forEach((key, value) {
      Map<String, Map<String, bool>> _temp = {};
      _temp[key] = {};
      value.forEach((innerKey, innerValue) {
        if (innerValue is bool) {
          _temp[key]![innerKey] = innerValue;
        }
      });
      drawerSettings.addAll(_temp);
    });
    //--------Purchase Drawer Settings--------//

    await getAPIData().then((value) {
      selectedPaymentType(paymentTypeRepo.paymentTypes.first);
      var invoiceNumber = purchaseRepo.purchaseLists.isNotEmpty
          ? (purchaseRepo.purchaseLists.first.invoice ?? "")
          : '';
      invoiceNoController.text = AcnooUtils.getNextInvoice(invoiceNumber) ?? '';

      updateSupplierList();
      update();
    });

    //Get The added item list
    selectedProducts(purchaseRepo.items);
    checkIfEditMode(isEditMode).then((value) => update());

    super.onInit();
  }

  @override
  void onClose() {
    purchaseRepo.items.clear();
    super.onClose();
  }
}
