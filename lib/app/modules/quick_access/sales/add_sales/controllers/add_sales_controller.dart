import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../../../../data/business/parties/parties_model.dart'
    as partiesModel;
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/sales/installment_days/days_model.dart'
    as daysModel;
import '../../../../../data/business/sales/installment_days/days_repo.dart';
import '../../../../../data/business/sales/installment_type/installment_type_repo.dart';
import '../../../../../data/business/sales/payment_type/payment_type_repo.dart';
import '../../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/products/capacity/capacities_model.dart' as pCpm;
import '../../../../../data/products/colors/colors_model.dart' as pCm;
import '../../../../../data/products/products/product_search_list_model.dart'
    as pslm;
import '../../../../../data/products/products/products_model.dart' as pm;
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/sizes/sizes_model.dart' as pSm;
import '../../../../../data/products/types/types_model.dart' as pTm;
import '../../../../../data/products/warehouse/warehouse_model.dart' as wm;
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/products/weight/weights_mode.dart' as pWm;
import '../../../../../data/user_info/bank_accounts/banks_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../sales_list/controllers/sales_list_controller.dart';

class AddSalesController extends GetxController {
  //-----------Add Sales Drawer Key----------//
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  //-----------Add Sales Drawer Key----------//

  //-----------Api Repos------------//
  final partiesRepo = PartiesRepoSingleton.instance;
  final productRepo = ProductRepoSingleton.instance;
  final installmentDaysRepo = InstallmentDaysRepoSingleton.instance;
  final installmentTypeRepo = InstallmentTypeRepoSingleton.instance;
  final paymentTypeRepo = PaymentTypesRepoSingleton.instance;
  final bankRepo = BanksRepoSingleton.instance;
  final warehouseRepo = WarehouseRepository.getInstance();
  final salesRepo = SalesRepoSingleton.instance;
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final dueListRepo = DueListRepoSingleton.instance;

  //-----------Api Repos------------//

  //--------Get API Data---------//
  RxBool isLoading = false.obs;

  Future<void> getAPIData() async {
    isLoading(true);
    bool complete = await paymentTypeRepo.getPaymentTypes();

    complete ? isLoading(false) : isLoading(true);
    update();
    await installmentDaysRepo.getInstallmentDays();
    await bankRepo.getBankList();

    await installmentTypeRepo.getInstallmentType();

    update();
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

  //-----------Sales Editing Functions----------//
  bool isEditMode = false;
  int? _saleId;

  Future<void> checkIfEditMode(bool mode) async {
    if (!mode) return;

    // Get Sale Data
    final _data = Get.arguments?["editSalesValue"];
    if (_data == null || _data is! SaleData) return;
    _saleId = _data.id;
    // Get Sale Data

    // Get Party Data
    if (_data.creditCash?.trim().toLowerCase() == 'cash') {
      buyerNameController.text = _data.party?.name ?? '';
      buyerPhoneController.text = _data.party?.phone ?? '';
    } else {
      selectedParty.value = partiesRepo.partiesList.firstWhere(
        (_p) => _p?.id == _data.partyId,
        orElse: () => partiesModel.Party(
          id: _data.partyId,
          name: _data.party?.name,
        ),
      );
      partyListController.text = selectedParty.value?.name ?? '';
    }
    selectedSalesMode.value = _data.creditCash ?? 'Credit';
    // Get Party Data
    // Get Sale Details
    invoiceNoController.text = "${_data.prefix ?? ''}${_data.invoice ?? ''}";
    if (_data.saleDate != null) {
      dateController.text = DateFormat("dd/MM/yyyy").format(_data.saleDate!);
      timeController.text = DateFormat("hh:mm a").format(_data.saleDate!);
    }

    if (_data.warehouseId != null) {
      warehouseRepo.getWarehouseList().then(
            (_) => selectedWarehouse = _data.warehouseId,
          );
    }

    if (_data.saleDetails != null && _data.saleDetails!.isNotEmpty) {
      final _partyType = _data.party?.partyType;

      for (final _saleItem in _data.saleDetails!) {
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
            salePrice: _data.party?.partyType == "3"
                ? _saleItem.salePrice
                : _saleItem.productStock?.salePrice,
            dealerPrice: _data.party?.partyType == "2"
                ? _saleItem.salePrice
                : _saleItem.productStock?.dealerPrice,
            wholesalePrice: _data.party?.partyType == "4"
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
        List<String>? _selectedFreeSerial = _saleItem.freeSerialNo;
        int _pQty =
            (_saleItem.quantity ?? 0) + (_saleItem.productStock?.quantity ?? 0);

        int _pFQty = (_saleItem.freeQuantity ?? 0) +
            (_saleItem.saleFreeQuantity ?? 0) +
            (_saleItem.productStock?.freeQuantity ?? 0);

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
          quantity:
              (_saleItem.quantity ?? 0) + (_saleItem.saleFreeQuantity ?? 0),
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
        salesRepo.items.add(_retrivedItem);
      }
    }

    totalAmount = _data.totalAmount ?? 0;
    paidAmount = _data.paidAmount ?? 0;
    receivedAmountController.text = (_data.paidAmount ?? 0).addCommaSeparator;
    dueAmount = _data.dueAmount ?? 0;
    isReceived(_data.grandTotal == _data.paidAmount);

    /*------------------Discount Amount------------------*/
    discountAmount = _data.discount ?? 0;
    discountInCashController.text = (_data.discount ?? 0).addCommaSeparator;
    discountInPercentController.text =
        (_data.discountPercent ?? 0).addCommaSeparator;
    /*------------------Discount Amount------------------*/

    /*------------------VAT Amount------------------*/
    vatAmount = _data.vatAmount ?? 0;
    vatInCashController.text = (_data.vatAmount ?? 0).addCommaSeparator;
    vatInPercentController.text = (_data.vatPercent ?? 0).addCommaSeparator;
    /*------------------VAT Amount------------------*/

    // handleUpdatingValues(
    //   receivedAmount: _data.paidAmount?.toString() ?? "0",
    //   isPercentDiscount: true,
    //   isPercentTax: true,
    // );

    // Get Sale Details

    //Payment Details
    selectedPaymentType = _data.paymentTypeId;
    switch (selectedPaymentType) {
      // Bank  Sale
      case 2:
        {
          selectedBank = _data.bankId;
          bankTransactionIDController.text = _data.transactionid ?? '';
        }
        break;

      // Mobile Banking Sale
      case 4:
        {
          selectedMobileBank = _data.bankId;
          mobileBankTransactionIDController.text = _data.transactionid ?? '';
        }
        break;

      //Loan Sale
      case 5:
        {
          interestInPercentController.text =
              (_data.interestRate ?? 0).toStringAsFixed(2);
          interestInCashController.text =
              (_data.interestAmount ?? 0).toStringAsFixed(2);

          totalLoanAmount = _data.dueInstallmentAmount ?? 0;

          numberOfInstallmentController.text =
              (_data.numInstallment ?? 0).toString();
          installmentAmountController.text =
              (_data.installmentAmount ?? 0).toString();

          //Retrive selected days
          if (_data.installmentTypeId == 1 || _data.installmentTypeId == 2) {
            for (var _installment in _data.dueInstallments!) {
              selectedDay.addIf(
                !selectedDay.contains(installmentDaysRepo.installmentDays
                    .firstWhere((element) => element.id == _installment.dayId)),
                installmentDaysRepo.installmentDays
                    .firstWhere((element) => element.id == _installment.dayId),
              );
            }
          }
          selectedinstallmentType = _data.installmentTypeId?.toInt();

          print(selectedinstallmentType);

          var _installmentStartDate = _data.dueInstallmentDate;
          if (_installmentStartDate is DateTime) {
            installmentStartDate.text =
                DateFormat("dd MMM yyyy").format(_installmentStartDate);
          }
        }
        break;
      default:
        break;
    }
    //Payment Details
  }

  //-----------Sales Editing Functions----------//

  //-------------Add Sales Form Field Controlelrs--------------//
  final itemState = GlobalKey<FormFieldState<List<TransactionableProduct>>>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  //------Basic Info------//
  late final invoiceNoController = TextEditingController();
  late final dateController = TextEditingController();
  late final timeController = TextEditingController();
  late final partyListController = TextEditingController();
  late final buyerNameController = TextEditingController();
  late final buyerPhoneController = TextEditingController();

  //------Basic Info------//

  //------Sale Amounts------//
  late final discountInPercentController = TextEditingController();
  late final discountInCashController = TextEditingController();

  late final vatInPercentController = TextEditingController();
  late final vatInCashController = TextEditingController();

  late final receivedAmountController = TextEditingController();
  late final dueDateController = TextEditingController();

  //------Sale Amounts------//

  //------Bank & Mobile banking Payment Info------//
  late final bankTransactionIDController = TextEditingController();

  late final mobileBankTransactionIDController = TextEditingController();

  //------Bank & Mobile banking Payment Info------//

  //------Cheque Payment Info------//
  late final chequeNumberController = TextEditingController();
  late final descriptionController = TextEditingController();

  //------Cheque Payment Info------//

  //------Loan Payment Info------//
  late final interestInPercentController = TextEditingController();
  late final interestInCashController = TextEditingController();

  late final numberOfInstallmentController = TextEditingController();
  late final installmentAmountController = TextEditingController();

  late final installmentStartDate = TextEditingController();

  //------Loan Payment Info------//

  //-------------Add Sales Form Field Controlelrs--------------//

  //-------------Sales Drawer Settings--------------//
  final businessSettings = Get.find<BusinessSettingsRepository>();
  Map<String, Map<String, bool>> drawerSettings = {};

  Future<void> handleSavingSettings({
    required bool isOpened,
    Function(String error)? onError,
  }) async {
    if (!isOpened) {
      try {
        String? _savedSettings = await businessSettings.updateBusinessSettings(
          settingsType: ABSettingsType.SALE,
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

  //-------------Sales Drawer Settings--------------//

  //--------Get Customer's List---------//
  RxList<partiesModel.Party?> customerList = RxList<partiesModel.Party?>([]);

  List<partiesModel.Party?> handleSearch({required String query}) {
    String _trimmedQuery = query.trim().toLowerCase();
    var _targetList = partiesRepo.partiesList.where((p) => p?.partyType != '1');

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

  void updateCustomerList() {
    customerList(
      partiesRepo.partiesList.where((p) => p?.partyType != "1").toList(),
    );
  }

  //--------Get Customer's List---------//

  //---------Selected Options----------//
  List<String> salesMode = [LangKeys.credit.tr, LangKeys.cash.tr];
  RxString selectedSalesMode = RxString('');

  void handleSalesMode(String value) {
    selectedSalesMode.value = value;
    selectedParty.value = null;
    partyListController.clear();
    buyerNameController.clear();
    buyerPhoneController.clear();
    handleUpdatingValues(
      receivedAmount: receivedAmountController.text,
    );

    update();
  }

  Rx<partiesModel.Party?> selectedParty = Rx<partiesModel.Party?>(null);

  RxList<TransactionableProduct> selectedProducts =
      <TransactionableProduct>[].obs;
  int? selectedWarehouse;
  int? selectedPaymentType;
  int? selectedBank;
  int? selectedMobileBank;

  int? selectedinstallmentType;

  //if Received
  RxBool isReceived = false.obs;

  //---------Selected Options----------//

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

    num _grandTotal = calculateGrandTotalAmount(
      discount: _discountAmount,
      vat: _vatAmount,
    );

    num _dueAmount = calculateDueAmount(
      receivedAmount: _receivedAmount,
      grandTtl: _grandTotal,
    );

    num _totalLoanAmount = (handleInterestAmount(
          loanAmount: _dueAmount,
          isPercent: true,
        ) +
        _dueAmount);

    subtotalAmount = _subtotal;
    discountAmount = _discountAmount;
    totalAmount = _totalAmount;
    vatAmount = _vatAmount;
    grandTotal = _grandTotal;
    paidAmount = _receivedAmount;
    dueAmount = _dueAmount;
    totalLoanAmount = _totalLoanAmount;
  }

  //-----Calculate Subtotal-----//
  num calculateSubtotalAmount() {
    num _subtotalAmount = selectedProducts.fold(0, (previousValue, element) {
      num _salePrice = getPriceBasedOnPartyType(element);
      int _quantity = element.quantity.toInt();
      return previousValue + (_salePrice * _quantity);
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

  /*
  void handleChangingParty(partiesModel.Party? party) {
    if (party == null) return;

    if (selectedParty.value == null) {
      selectedParty.value = party;
      return;
    }

    if (selectedParty.value?.partyType != party.partyType) {
      selectedProducts.clear();
      salesRepo.items.clear();
      receivedAmountController.clear();
      discountInCashController.clear();
      discountInPercentController.clear();
      vatInCashController.clear();
      vatInPercentController.clear();
      selectedParty.value = party;
      return;
    }
  }
  */

  num getPriceBasedOnPartyType(TransactionableProduct product) {
    if (selectedParty.value == null) return product.salePrice;

    return switch (selectedParty.value?.partyType) {
      "2" => product.dealerPrice,
      "3" => product.salePrice,
      "4" => product.wholesalePrice,
      _ => product.salePrice,
    };
  }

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
        discountInCashController.text = _discountInCash.toStringAsFixed(2);
        _discountAmount = _discountInCash;
      }
    } else {
      num _cashDiscount =
          num.tryParse(discountInCashController.text.removeComma) ?? 0;
      if (subtotal == 0) {
        _discountAmount = 0;
        discountInCashController.text = _discountAmount.toString();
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
      num _percentVAT =
          num.tryParse(vatInPercentController.text.removeComma) ?? 0;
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
      num _cashVAT = num.tryParse(vatInCashController.text.removeComma) ?? 0;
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

  //--------Selected Loan Options--------//
  num interestAmount = 0;
  num totalLoanAmount = 0;

  num handleInterestAmount({
    bool isPercent = false,
    required num loanAmount,
  }) {
    num _totalInterest = 0;
    if (isPercent) {
      num _interestPercent =
          num.tryParse(interestInPercentController.text) ?? 0;
      if (loanAmount == 0) {
        _totalInterest = 0;
        interestInCashController.text = _totalInterest.toString();
        interestInPercentController.text = _totalInterest.toString();
      } else {
        num _interestInCash = (loanAmount * _interestPercent) / 100;
        interestInCashController.text = _interestInCash.toStringAsFixed(2);
        _totalInterest = _interestInCash;
      }
    } else {
      num _cashInterest = num.tryParse(interestInCashController.text) ?? 0;
      if (loanAmount == 0) {
        _totalInterest = 0;
        interestInCashController.text = _totalInterest.toString();
        interestInPercentController.text = _totalInterest.toString();
      } else {
        num _interestInPercent = (_cashInterest / loanAmount) * 100;
        interestInPercentController.text =
            _interestInPercent.toStringAsFixed(2);
        _totalInterest = _cashInterest;
      }
    }

    interestAmount = _totalInterest;
    String _tempTotal = (loanAmount + _totalInterest).toStringAsFixed(2);
    totalLoanAmount = num.tryParse(_tempTotal) ?? 0;
    return _totalInterest;
  }

  void calculateInstallment({
    required num totalLoanAmount,
    bool countInstallment = true,
  }) {
    num installmentAmount;
    TextEditingController targetController;
    String errorMessage;

    if (countInstallment) {
      targetController = numberOfInstallmentController;
      errorMessage = "Enter a valid installment";
    } else {
      targetController = installmentAmountController;
      errorMessage = "Enter a valid installment amount";
    }

    try {
      installmentAmount = num.parse(targetController.text);
    } catch (e) {
      // Handle the case where the input cannot be parsed as a num
      numberOfInstallmentController.clear();
      installmentAmountController.clear();
      showScaffoldToast(
        context: Get.context!,
        message: errorMessage,
      );
      return;
    }

    if (installmentAmount <= 0 || installmentAmount > totalLoanAmount) {
      numberOfInstallmentController.clear();
      installmentAmountController.clear();
      showScaffoldToast(
        context: Get.context!,
        message: errorMessage,
      );
      return;
    }

    if (!countInstallment) {
      num numOfInstallment = totalLoanAmount / installmentAmount;
      numberOfInstallmentController.text = (numOfInstallment.ceil()).toString();
    } else {
      num installmentInCash = totalLoanAmount / installmentAmount;
      installmentAmountController.text = installmentInCash.toStringAsFixed(2);
    }
  }

  //--------Selected Loan Options--------//

  //---------Amount Calculations----------//

  RxList<daysModel.Day> selectedDay = <daysModel.Day>[].obs;

  void addInstallmentDays(
      {required daysModel.Day day, required String installmentType}) {
    bool alreadySelected = selectedDay.any((element) => element.id == day.id);

    if (installmentType == "Weekly") {
      if (alreadySelected) {
        selectedDay.removeWhere((element) => element.id == day.id);
      } else {
        // Clear the previously selected days before adding the new one
        selectedDay.clear();
        selectedDay.add(day);
      }
    } else {
      if (alreadySelected) {
        selectedDay.removeWhere((element) => element.id == day.id);
      } else {
        selectedDay.add(day);
      }
    }
    update();
  }

  //--------Add Sales Function--------//
  Future<void> handleAddingSales() async {
    // Check if item card it empty
    if (salesRepo.items.isEmpty) {
      showScaffoldToast(
        context: Get.context!,
        message: LangKeys.pleaseAddAnItemFirst.tr,
      );
      return;
    }

    //Loan Payment Data
    num? _interestRate;
    num? _interestAmount;
    int? _installmentTypeID;
    int? _numberOfInstallment;
    num? _installmentAmount;
    List<daysModel.Day>? _daysID;

    // Bank ID
    int? _bankID;
    String? _tranctionID;

    //Format Installment Start Date
    String? _dueInstallmentDate;
    if (installmentStartDate.text.isNotEmpty) {
      DateTime _installmentStartDateRaw =
          DateFormat("dd MMM yyyy").parse(installmentStartDate.text);
      _dueInstallmentDate =
          DateFormat("dd/MM/yyyy").format(_installmentStartDateRaw);
    }
    String? _dueDate;
    if (dueAmount > 0 && dueDateController.text.isNotEmpty) {
      _dueDate = dueDateController.text;
    }

    //Check Payment id
    switch (selectedPaymentType) {
      // Bank Payment
      case 2:
        {
          _bankID = selectedBank;
          _tranctionID = bankTransactionIDController.text;
          break;
        }

      case 3:
        {
          _tranctionID = chequeNumberController.text;
          break;
        }

      // Mobile Bank Payment
      case 4:
        {
          _bankID = selectedMobileBank;
          _tranctionID = mobileBankTransactionIDController.text;
          break;
        }

      //Loan Sale
      case 5:
        {
          _interestRate = num.tryParse(interestInPercentController.text) ?? 0;
          _interestAmount = interestAmount;
          _installmentTypeID = selectedinstallmentType;
          _numberOfInstallment =
              int.tryParse(numberOfInstallmentController.text);
          _installmentAmount =
              num.tryParse(installmentAmountController.text) ?? 0;

          //Check if installment days are selected
          if (selectedinstallmentType == 1 || selectedinstallmentType == 2) {
            String? _collectionError;

            if (selectedDay.isEmpty) {
              _collectionError = "Please select installment days";
            } else if (selectedinstallmentType == 1 && selectedDay.length < 2) {
              _collectionError = "Daily collection must have at least 2 days";
            } else {
              // ignore: invalid_use_of_protected_member
              _daysID = selectedDay.value;
            }

            if (_collectionError != null) {
              showScaffoldToast(
                context: Get.context!,
                message: _collectionError,
              );
              return;
            }
          }

          //Check if installment amount is entered
          if (installmentAmountController.text.isEmpty) {
            num _installmentAmount =
                num.tryParse(installmentAmountController.text) ?? 0;

            String? _installmentError;
            if (_installmentAmount <= 0) {
              _installmentError = "Please enter installment amount";
            }
            showScaffoldToast(
              context: Get.context!,
              message: _installmentError ?? '',
            );
            return;
          }

          //Check if installment start date is selected
          if (installmentStartDate.text.isEmpty) {
            showScaffoldToast(
              context: Get.context!,
              message: LangKeys.pleaseSelectInstallmentStartDate.tr,
            );
            return;
          }
          break;
        }
      default:
    }

    final _result = await Get.showOverlay(
      asyncFunction: () async => await salesRepo.addSale(
        saleMode: selectedSalesMode.value,
        partyID: selectedParty.value?.id,
        partyType: selectedParty.value?.partyType,
        buyerName: buyerNameController.text,
        buyerPhoneNumber: buyerPhoneController.text,
        userID: userInfoRepo.userInfo!.id!,
        warehouseID: selectedWarehouse,
        saleDate: dateController.text.addTimeWithDate(timeController.text),
        items: salesRepo.items,
        subtotalAmount: subtotalAmount,
        discountInPercent: num.tryParse(discountInPercentController.text) ?? 0,
        discountAmount: discountAmount,
        vatInPercent: num.tryParse(vatInPercentController.text) ?? 0,
        vatAmount: vatAmount,
        grandTotal: grandTotal,
        paidAmount: dueAmount <= 0 ? grandTotal : paidAmount,
        dueAmount: dueAmount <= 0 ? 0 : dueAmount,
        paymentTypeID: paidAmount <= 0 ? 6 : selectedPaymentType!,

        //Loan Fields
        interestRate: _interestRate,
        interestAmount: _interestAmount,
        installmentTypeID: _installmentTypeID,
        numberOfInstallment: _numberOfInstallment,
        installmentAmount: _installmentAmount,
        dueInstallmentDate: switch (selectedPaymentType) {
          5 => _dueInstallmentDate,
          _ => _dueDate,
        },
        daysID: _daysID,

        // Bank & Mobile Banking
        bankID: _bankID,
        transactionID: _tranctionID,

        note: descriptionController.text,
        image: image.value,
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
      salesRepo.items.clear();
      salesRepo.getSaleList();
      productRepo.updateProductList();
      partiesRepo.updatePartiesList();
      dueListRepo.updateDueList();
      _updateDependencies();

      final _saleInvoiceJson = _result['message']['data']['sale'];
      SaleData? saleInvoiceModel = SaleData.fromJson(_saleInvoiceJson);
      Get.offNamed(
        '/invoice-print-setting',
        arguments: {'invoiceData': saleInvoiceModel},
      );
    } else {
      return showScaffoldToast(
        context: Get.context!,
        message: _result["message"]?["message"].toString() ?? 'Unknown error',
      );
    }
  }

  //--------Add Sales Function--------//

  //--------Edit Sales Function--------//
  Future<void> handleEditingSales() async {
    // Check if item card it empty
    if (salesRepo.items.isEmpty) {
      showScaffoldToast(
        context: Get.context!,
        message: LangKeys.pleaseAddAnItemFirst.tr,
      );
      return;
    }

    //Loan Payment Data
    num? _interestRate;
    num? _interestAmount;
    int? _installmentTypeID;
    int? _numberOfInstallment;
    num? _installmentAmount;
    List<daysModel.Day>? _daysID;

    // Bank ID
    int? _bankID;
    String? _tranctionID;

    //Format Installment Start Date
    String? _dueInstallmentDate;
    if (installmentStartDate.text.isNotEmpty) {
      DateTime _installmentStartDateRaw =
          DateFormat("dd MMM yyyy").parse(installmentStartDate.text);
      _dueInstallmentDate =
          DateFormat("dd/MM/yyyy").format(_installmentStartDateRaw);
    }
    String? _dueDate;
    if (dueAmount > 0 && dueDateController.text.isNotEmpty) {
      _dueDate = dueDateController.text;
    }

    //Check Payment id
    switch (selectedPaymentType) {
      // Bank Payment
      case 2:
        {
          _bankID = selectedBank;
          _tranctionID = bankTransactionIDController.text;
          break;
        }

      // Mobile Bank Payment
      case 4:
        {
          _bankID = selectedMobileBank;
          _tranctionID = mobileBankTransactionIDController.text;
          break;
        }

      //Loan Sale
      case 5:
        {
          _interestRate = num.tryParse(interestInPercentController.text) ?? 0;
          _interestAmount = interestAmount;
          _installmentTypeID = selectedinstallmentType;
          _numberOfInstallment =
              int.tryParse(numberOfInstallmentController.text);
          _installmentAmount =
              num.tryParse(installmentAmountController.text) ?? 0;

          //Check if installment days are selected
          if (selectedinstallmentType == 1 || selectedinstallmentType == 2) {
            String? _collectionError;

            if (selectedDay.isEmpty) {
              _collectionError = "Please select installment days";
            } else if (selectedinstallmentType == 1 && selectedDay.length < 2) {
              _collectionError = "Daily collection must have at least 2 days";
            } else {
              // ignore: invalid_use_of_protected_member
              _daysID = selectedDay.value;
            }

            if (_collectionError != null) {
              showScaffoldToast(
                context: Get.context!,
                message: _collectionError,
              );
              return;
            }
          }

          //Check if installment amount is entered
          if (installmentAmountController.text.isEmpty) {
            num _installmentAmount =
                num.tryParse(installmentAmountController.text) ?? 0;

            String? _installmentError;
            if (_installmentAmount <= 0) {
              _installmentError = "Please enter installment amount";
            }
            showScaffoldToast(
              context: Get.context!,
              message: _installmentError ?? '',
            );
            return;
          }

          //Check if installment start date is selected
          if (installmentStartDate.text.isEmpty) {
            showScaffoldToast(
              context: Get.context!,
              message: LangKeys.pleaseSelectInstallmentStartDate.tr,
            );
            return;
          }
          break;
        }
      default:
    }

    final _result = await Get.showOverlay(
      asyncFunction: () async => await salesRepo.updateSale(
        saleID: _saleId!,
        saleMode: selectedSalesMode.value,
        partyID: selectedParty.value?.id,
        partyType: selectedParty.value?.partyType,
        buyerName: buyerNameController.text,
        buyerPhoneNumber: buyerPhoneController.text,
        userID: userInfoRepo.userInfo!.id!,
        warehouseID: selectedWarehouse,
        saleDate: dateController.text.addTimeWithDate(timeController.text),
        items: salesRepo.items,
        subtotalAmount: subtotalAmount,
        discountInPercent: num.tryParse(discountInPercentController.text) ?? 0,
        discountAmount: discountAmount,
        vatInPercent: num.tryParse(vatInPercentController.text) ?? 0,
        vatAmount: vatAmount,
        grandTotal: grandTotal,
        paidAmount: dueAmount <= 0 ? grandTotal : paidAmount,
        dueAmount: dueAmount <= 0 ? 0 : dueAmount,
        paymentTypeID: paidAmount <= 0 ? 6 : selectedPaymentType!,

        //Loan Fields
        interestRate: _interestRate,
        interestAmount: _interestAmount,
        installmentTypeID: _installmentTypeID,
        numberOfInstallment: _numberOfInstallment,
        installmentAmount: _installmentAmount,
        dueInstallmentDate: switch (selectedPaymentType) {
          5 => _dueInstallmentDate,
          _ => _dueDate,
        },
        daysID: _daysID,

        // Bank & Mobile Banking
        bankID: _bankID,
        transactionID: _tranctionID,
        chequeNo: chequeNumberController.text,

        note: descriptionController.text,
        image: image.value,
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
      salesRepo.items.clear();
      salesRepo.getSaleList();
      productRepo.updateProductList();
      partiesRepo.updatePartiesList();
      dueListRepo.updateDueList();
      _updateDependencies();

      final _saleInvoiceJson = _result['message']['data']['sale'];
      SaleData? saleInvoiceModel = SaleData.fromJson(_saleInvoiceJson);
      Get.offNamed(
        '/invoice-print-setting',
        arguments: {'invoiceData': saleInvoiceModel},
      );
    } else {
      return showScaffoldToast(
        context: Get.context!,
        message: _result["message"]?["message"].toString() ?? 'Unknown error',
      );
    }
  }

  scanBarcode() async {
    String barcodeScanRes = await FlutterBarcodeScanner.scanBarcode(
        "#ff6666", "Cancel", true, ScanMode.BARCODE);
    if (barcodeScanRes != '-1') {
      var _saleItem =
          await productRepo.fetchSingleProduct(code: barcodeScanRes);
      if (_saleItem != null) {
        if (_saleItem.data == null) {
          showScaffoldToast(
            context: Get.context!,
            message: LangKeys.productNotFound.tr,
          );
          return;
        } else {
          if (_saleItem.data?.productStocks?.first.quantity == 0) {
            showScaffoldToast(
              context: Get.context!,
              message: LangKeys.productIsOutOfStock.tr,
            );
            return;
          } else {
            pslm.Product _product = pslm.Product(
              id: _saleItem.data?.id,
              name: _saleItem.data?.name,
              skuCode: _saleItem.data?.skuCode,
              salePrice: _saleItem.data?.productStocks?.firstOrNull?.salePrice,
              dealerPrice:
                  _saleItem.data?.productStocks?.firstOrNull?.dealerPrice,
              wholesalePrice:
                  _saleItem.data?.productStocks?.firstOrNull?.wholesalePrice,
              discountPercent:
                  _saleItem.data?.productStocks?.firstOrNull?.discountInPercent,
              productCategory: _saleItem.data?.productCategory?.name,
              productType: _saleItem.data?.productType?.name,
              pModel: _saleItem.data?.pModel?.name,
              pModelId: _saleItem.data?.pModel?.id,
              serialNo: _saleItem.data?.productStocks?.firstOrNull?.serialNo,
              freeSerialNo:
                  _saleItem.data?.productStocks?.firstOrNull?.freeSerialNo,
              quantity: _saleItem.data?.quantity,
              freeQuantity: _saleItem.data?.freeQuantity,
              unitPrice: _saleItem.data?.productStocks?.firstOrNull?.unitPrice,
              purchasePrice:
                  _saleItem.data?.productStocks?.firstOrNull?.purchasePrice,
              unit: _saleItem.data?.unit?.name,
              unitId: _saleItem.data?.unit?.id,
            );
            await Get.toNamed('/add-items', arguments: {
              "fromPurchase": false,
              "warehouseId": selectedWarehouse,
              "party_type": selectedParty.value?.partyType,
              "isFromBarcode": true,
              "product": _product,
            })?.then(
              (value) {
                handleUpdatingValues(
                  receivedAmount: receivedAmountController.text,
                );
                update();
              },
            );
          }
        }
      }
    }
  }

  //--------Edit Sales Function--------//

  //--------Update Dependencies--------//
  void _updateDependencies() {
    SalesListController? _salesListController;
    if (Get.isRegistered<SalesListController>()) {
      _salesListController = Get.find<SalesListController>();
    } else {
      _salesListController = Get.put(SalesListController());
    }
    if (_salesListController == null) return;

    _salesListController.pagingController.refresh();
  }

  //--------Update Dependencies--------//

  //--------Set Invoice Prefix--------//
  Future<void> setInvoicePrefix() async {
    await userInfoRepo.getNextInvoice().then((value) {
      if (value != null) {
        invoiceNoController.text = value.saleInvoice?.split('-').join('') ?? '';
      }
    });
  }

  //--------Set Invoice Prefix--------//

  @override
  void onInit() async {
    isEditMode = Get.arguments['isEditMode'] ?? false;
    //--------Sale Drawer Settings--------//
    businessSettings.cloudSettings?.saleSettings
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
    //--------Sale Drawer Settings--------//

    if (!isEditMode) {
      selectedSalesMode.value = salesMode.first;
      dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
      dueDateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
      timeController.text = DateFormat('hh:mm a').format(DateTime.now());
      setInvoicePrefix();
    } else {
      checkIfEditMode(isEditMode).then((_) => update());
    }
    selectedProducts(salesRepo.items);
    updateCustomerList();

    await getAPIData().then((_) {
      selectedinstallmentType = installmentTypeRepo.installmentType.first.id;
      update();
    });
    super.onInit();
  }

  @override
  void onClose() {
    salesRepo.items.clear();
    super.onClose();
  }
}
