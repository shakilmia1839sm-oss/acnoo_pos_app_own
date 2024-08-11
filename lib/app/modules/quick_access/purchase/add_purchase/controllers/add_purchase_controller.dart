import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/parties/parties_model.dart'
    as partiesModel;
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/sales/payment_type/payment_type_model.dart'
    as paymentType;
import '../../../../../data/business/sales/payment_type/payment_type_repo.dart';
import '../../../../../data/products/capacity/capacities_model.dart' as pCpm;
import '../../../../../data/products/colors/colors_model.dart' as pCm;
import '../../../../../data/products/products/products_model.dart' as pdm;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/purchase/purchase_list_model.dart' as pLm;
import '../../../../../data/products/purchase/purchase_repo.dart';
import '../../../../../data/products/sizes/sizes_model.dart' as pSm;
import '../../../../../data/products/types/types_model.dart' as pTm;
import '../../../../../data/products/units/units_repo.dart';
import '../../../../../data/products/warehouse/warehouse_model.dart' as wm;
import '../../../../../data/products/warehouse/warehouse_model.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/products/weight/weights_mode.dart' as pWm;
import '../../../../../data/user_info/bank_accounts/banks_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../purchase_list/controllers/purchase_list_controller.dart';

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
  final warehouseRepo = WarehouseRepository.getInstance();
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
    if (!mode) return;
    final _data = Get.arguments?["editPurchaseValue"];
    if (_data == null || _data is! pLm.PurchaseData) return;

    // Assign Text Field's value
    final _hasCustomInvoice = (_data.prefix?.isEmpty == true);
    if (_hasCustomInvoice) {
      invoiceNoController.text = _data.invoice ?? '';
    } else {
      _prefix = _data.prefix;
      _nextInvoice = _data.invoice;
      invoiceNoController.text = "${_prefix}${_nextInvoice}";
    }

    if (_data.purchaseDate != null) {
      final _formattedDate =
          DateFormat('dd/MM/yyyy').format(_data.purchaseDate!);
      final _formattedTime = DateFormat('hh:mm a').format(_data.purchaseDate!);
      dateController.text = _formattedDate;
      timeController.text = _formattedTime;
    }

    partiesRepo.getPartiesList().then(
      (_) {
        selectedParty(
          partiesRepo.partiesList.firstWhereOrNull(
            (e) => e?.id == _data.partyId,
          ),
        );
        partyListController.text = selectedParty.value?.name ?? '';
      },
    );

    // Get Purchase Items
    if (_data.purchaseDetails != null && _data.purchaseDetails!.isNotEmpty) {
      for (final _purchaseItem in _data.purchaseDetails!) {
        final bool _isVariation = (_purchaseItem.variation != null &&
            _purchaseItem.variation!.isNotEmpty);

        wm.Warehouse? _warehouse;
        if (_purchaseItem.warehouseId != null) {
          await warehouseRepo.getWarehouseList().then(
                (_) =>
                    _warehouse = warehouseRepo.warehouseList.firstWhereOrNull(
                  (element) =>
                      element.id == _purchaseItem.productStock?.warehouseId,
                ),
              );
        }
        List<pdm.CustomVariation> _variationList = [];
        if (_isVariation) {
          final _variation = pdm.CustomVariation(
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

        List<String> _prevSerial = [
          ...(_purchaseItem.productStock?.serialNo ?? []),
        ];
        List<String> _prevFreeSerial = [
          ...(_purchaseItem.productStock?.freeSerialNo ?? []),
        ];

        List<String>? _selectedSerial = [
          ...(_purchaseItem.serialNo ?? []),
        ];
        List<String>? _selectedFreeSerial = [
          ...(_purchaseItem.freeSerialNo ?? []),
        ];

        final _retrivedItem = TransactionableProduct(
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
          quantity: _purchaseItem.quantity ?? 0,
          serialNo: _prevSerial,
          selectedSerialNo: _selectedSerial,
          freeQuantity: _purchaseItem.freeQuantity ?? 0,
          freeSerialNo: _prevFreeSerial,
          selectedfreeSerialNo: _selectedFreeSerial,
          productQuantity: _purchaseItem.productStock?.quantity ?? 0,
          productFreeQuantity: _purchaseItem.productStock?.freeQuantity,
          discount: _purchaseItem.discount,
          discountInPercent: _purchaseItem.productStock?.discountPercent,
          isPercentDiscount:
              _purchaseItem.discountType?.trim().toLowerCase() != 'fixed',
          unit: pdm.Brand(
            id: _purchaseItem.productStock?.product?.unit?.id,
            name: _purchaseItem.productStock?.product?.unit?.name,
          ),
          warehouseId: _purchaseItem.productStock?.warehouseId,
          warehouseName: _warehouse?.name,
          variation: _variationList,
        );

        purchaseRepo.items.add(_retrivedItem);
      }
    }

    receivedAmountController.text = _data.paidAmount?.addCommaSeparator ?? '';
    discountInCashController.text = _data.discount?.addCommaSeparator ?? '';
    discountInPercentController.text =
        _data.discountPercent?.addCommaSeparator ?? '';

    vatInCashController.text = _data.vat?.addCommaSeparator ?? '';
    vatInPercentController.text = _data.vatPercent?.addCommaSeparator ?? '';

    // Assign Calculation Amounts
    totalAmount = _data.totalAmount ?? 0;
    paidAmount = _data.paidAmount ?? 0;
    grandTotal = _data.grandTotal ?? 0;
    isReceived(grandTotal == paidAmount);

    handleUpdatingValues(
      receivedAmount: paidAmount.toString(),
      isPercentDiscount: true,
      isPercentTax: true,
    );

    paymentTypeRepo.getPaymentTypes().then(
          (_) => selectedPaymentType(
            paymentTypeRepo.paymentTypes.firstWhereOrNull(
              (e) => e.id == _data.paymentTypeId,
            ),
          ),
        );

    editPurchaseValue = _data;
  }
  //-----------Purchase Editing Functions----------//

  //-------------Add Purchase Form Field Controlelrs--------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final itemState = GlobalKey<FormFieldState<List<TransactionableProduct>>>();

  //------Basic Info------//
  late final invoiceNoController = TextEditingController();
  late final dateController = TextEditingController();
  late final timeController = TextEditingController();
  late final partyListController = TextEditingController();
  //------Basic Info------//

  //------Purchase Amounts------//
  late final discountInPercentController = TextEditingController();
  late final discountInCashController = TextEditingController();

  late final vatInPercentController = TextEditingController();
  late final vatInCashController = TextEditingController();

  late final receivedAmountController = TextEditingController();
  //------Purchase Amounts------//

  //------Bank Payment Info------//
  //TODO:Fix Bank Payment after api upgrade
  late final bankNameController = TextEditingController();
  late final bankAccountNumberController = TextEditingController();
  //------Bank Payment Info------//

  //------Cheque Payment Info------//
  late final chequeNumberController = TextEditingController();
  late final descriptionController = TextEditingController();
  //------Cheque Payment Info------//

  //------Bank & Mobile banking Payment Info------//
  late final bankTransactionIDController = TextEditingController();

  late final mobileBankTransactionIDController = TextEditingController();
  //------Bank & Mobile banking Payment Info------//

  late final dueDateController = TextEditingController();
  late final installmentStartDate = TextEditingController();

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
          message: LangKeys.enterValidDiscountAmount.tr,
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
  void handleAddPurchase() async {
    final _systemInvoice = ((_prefix == null || (_prefix?.isEmpty == true)) &&
            (_nextInvoice == null || (_nextInvoice?.isEmpty == true)))
        ? ''
        : '${_prefix}${_nextInvoice}';
    final _hasCustomInvoice = invoiceNoController.text != _systemInvoice;

    await Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await purchaseRepo.addPurchase(
          prefix: _hasCustomInvoice ? '' : (_prefix ?? ''),
          invoiceNumber: _hasCustomInvoice
              ? invoiceNoController.text
              : (_nextInvoice ?? ''),
          partyID: selectedParty.value!.id!,
          userID: userInfoRepo.userInfo!.id!,
          purchaseDate:
              dateController.text.addTimeWithDate(timeController.text),
          items: purchaseRepo.items,

          //TODO:Fix GT Calculation
          totalAmount: subtotalAmount,
          grandTotalAmount: grandTotal,
          discountInPercent:
              num.tryParse(discountInPercentController.text) ?? 0,
          discountAmount: discountAmount,
          vatInPercent: num.tryParse(vatInPercentController.text) ?? 0,
          vatAmount: vatAmount,
          paidAmount: dueAmount <= 0 ? grandTotal : paidAmount,
          dueAmount: dueAmount <= 0 ? 0 : dueAmount,
          paymentTypeID: paidAmount <= 0 ? 6 : selectedPaymentType.value!.id,
          dueDate: dueAmount > 0 ? dueDateController.text : null,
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
            await _updateDependency();
            pLm.PurchaseData? _purchaseInvoiceData = pLm.PurchaseData.fromJson(
                result['message']?['data']?['purchase']);
            Get.offNamed(
              '/invoice-print-setting',
              arguments: {'invoiceData': _purchaseInvoiceData},
            );
          }
        }
      },
      loadingWidget: const AcnooLoadingWidget(),
    );
  }
  //---------Add Purchase Function----------//

  //---------Edit Purchase Function----------//
  void handleEditPurchase() async {
    final _systemInvoice = ((_prefix == null || (_prefix?.isEmpty == true)) &&
            (_nextInvoice == null || (_nextInvoice?.isEmpty == true)))
        ? ''
        : '${_prefix}${_nextInvoice}';
    final _hasCustomInvoice = invoiceNoController.text != _systemInvoice;

    await Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await purchaseRepo.updatePurchase(
          purchaseID: editPurchaseValue!.id!,
          prefix: _hasCustomInvoice ? '' : (_prefix ?? ''),
          invoiceNumber: _hasCustomInvoice
              ? invoiceNoController.text
              : (_nextInvoice ?? ''),
          partyID: selectedParty.value!.id!,
          userID: userInfoRepo.userInfo!.id!,
          purchaseDate:
              dateController.text.addTimeWithDate(timeController.text),
          dueDate: dueAmount > 0 ? dueDateController.text : null,
          items: purchaseRepo.items,

          //TODO:Fix GT Calculation
          totalAmount: subtotalAmount,
          grandTotalAmount: grandTotal,
          discountInPercent:
              num.tryParse(discountInPercentController.text) ?? 0,
          discountAmount: discountAmount,
          vatInPercent: num.tryParse(vatInPercentController.text) ?? 0,
          vatAmount: vatAmount,
          paidAmount: dueAmount <= 0 ? grandTotal : paidAmount,
          dueAmount: dueAmount <= 0 ? 0 : dueAmount,
          paymentTypeID: paidAmount <= 0 ? 6 : selectedPaymentType.value!.id,
          isAdjustment: 1,
          image: image.value,
          note: descriptionController.text,
        );

        if (result != null) {
          if (result['statusCode'] != 200) {
            showScaffoldToast(
              context: Get.context!,
              message: result['message']?['message']?['message']?.toString() ??
                  'Unknown Error',
            );
          } else {
            await _updateDependency();

            pLm.PurchaseData? _purchaseInvoiceData = pLm.PurchaseData.fromJson(
                result['message']?['data']?['purchase']);
            Get.offNamed(
              '/invoice-print-setting',
              arguments: {'invoiceData': _purchaseInvoiceData},
            );
          }
        }
      },
      loadingWidget: const AcnooLoadingWidget(),
    );
  }
  //---------Edit Purchase Function----------//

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
    purchaseRepo.items.clear();
    await Future.wait([
      purchaseRepo.updatePurchaseList(),
      productRepo.updateProductList(),
      partiesRepo.updatePartiesList(),
    ]);
  }

  //--------Set Invoice Prefix--------//
  String? _prefix;
  String? _nextInvoice;
  Future<void> setInvoicePrefix() async {
    await userInfoRepo.getNextInvoice().then((__) {
      _prefix = __?.purchasePrefix;
      _nextInvoice = __?.purchaseInvoice;

      final _newInvoice = ((_prefix == null || (_prefix?.isEmpty == true)) &&
              (_nextInvoice == null || (_nextInvoice?.isEmpty == true)))
          ? ''
          : '${_prefix}${_nextInvoice}';
      invoiceNoController.text = _newInvoice;
    });
  }
  //--------Set Invoice Prefix--------//

  @override
  void onInit() async {
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    dueDateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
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
      // selectedPaymentType(paymentTypeRepo.paymentTypes.first);

      if (!isEditMode) setInvoicePrefix();

      updateSupplierList();
      update();
    });

    //Get The added item list
    selectedProducts(purchaseRepo.items);
    await checkIfEditMode(isEditMode).then((value) => update());

    super.onInit();
  }

  @override
  void onClose() {
    purchaseRepo.items.clear();
    super.onClose();
  }
}
