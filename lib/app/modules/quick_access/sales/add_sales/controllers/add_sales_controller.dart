import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../data/business/due_list/due_list_repo.dart';
import '../../../../../data/business/parties/parties_model.dart'
    as partiesModel;
import '../../../../../data/user_info/bank_accounts/banks_repo.dart';

import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/sales/installment_days/days_model.dart'
    as daysModel;
import '../../../../../data/products/products/products_model.dart' as pm;

import '../../../../../data/products/colors/colors_model.dart' as pCm;
import '../../../../../data/products/sizes/sizes_model.dart' as pSm;
import '../../../../../data/products/weight/weights_mode.dart' as pWm;
import '../../../../../data/products/capacity/capacities_model.dart' as pCpm;
import '../../../../../data/products/types/types_model.dart' as pTm;

import '../../sales_list/controllers/sales_list_controller.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/business/sales/installment_days/days_repo.dart';
import '../../../../../data/business/sales/installment_type/installment_type_repo.dart';
import '../../../../../data/business/sales/payment_type/payment_type_repo.dart';
import '../../../../../data/business/sales/sale/sales_list_model.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../shared_controller/image_picker_controller.dart';
import '../../../../../widgets/common_widgets.dart';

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
  final warehouseRepo = WarehouseRepoSingleton.instance;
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
  SaleData? editSaleValue;
  Future<void> checkIfEditMode(bool mode) async {
    if (mode) {
      // If in edit mode, try to get the value associated with the key
      var argumentValue = Get.arguments?["editSalesValue"];

      // Check if the argumentValue is not null and is of type Product
      if (argumentValue != null && argumentValue is SaleData) {
        editSaleValue = argumentValue;
        print(editSaleValue?.toJson());

        //Change Party Data based on Sale Mode
        switch (editSaleValue?.creditCash) {
          case "Cash":
            {
              buyerNameController.text = editSaleValue?.party?.name ?? '';
              buyerPhoneController.text = editSaleValue?.party?.phone ?? '';
            }
            break;
          case "Credit":
            {
              try {
                selectedParty(
                  partiesRepo.partiesList.firstWhere(
                    (element) => element?.id == editSaleValue?.partyId,
                  ),
                );
              } catch (e) {
                selectedParty(partiesModel.Party(
                  id: editSaleValue?.partyId,
                  name: editSaleValue?.party?.name,
                ));
              }
              partyListController.text = editSaleValue?.party?.name ?? '';
            }
            break;

          default:
        }

        // Set Basic Info
        invoiceNoController.text = editSaleValue?.invoice ?? '';
        var saleDate = editSaleValue?.saleDate;
        dateController.text = DateFormat("dd/MM/yyyy").format(saleDate!);
        selectedWarehouse = editSaleValue?.warehouseId?.toInt();

        //Sale Amounts
        totalAmount = editSaleValue?.totalAmount ?? 0;
        paidAmount = editSaleValue?.paidAmount ?? 0;
        receivedAmountController.text =
            (editSaleValue?.paidAmount ?? 0).toString();
        dueAmount = editSaleValue?.dueAmount ?? 0;
        isReceived(editSaleValue?.grandTotal == editSaleValue?.paidAmount);

        //Retrive Added Items
        for (var sale in editSaleValue!.saleDetails!) {
          //Adding Product to list
          List<pm.CustomVariation> _variList = [];
          if (sale.variation != null && sale.variation!.isNotEmpty) {
            for (final _v in sale.variation!) {
              final _nV = pm.CustomVariation(
                id: _variList.length + 1,
                color: pCm.ProductColor(id: _v.colorId),
                size: pSm.ProductSize(id: _v.sizeId),
                weight: pWm.Weight(id: _v.weightId),
                capacity: pCpm.Capacity(id: _v.capacityId),
                type: pTm.Types(id: _v.typeId),
                serialNo: _v.serialNo,
                quantity: _v.quantity,
              );
              _variList.add(_nV);
            }
          }

          final _ep = TransactionableProduct(
            productId: "${sale.product?.id ?? 0}",
            productName: sale.product?.name ?? '',
            quantity: sale.quantity ?? 0,
            freeQuantity: sale.freeQuantity ?? 0,
            purchasePrice: sale.purchasePrice ?? 0,
            salePrice: sale.salePrice ?? 0,
            wholesalePrice: sale.product?.wholesalePrice ?? 0,
            dealerPrice: sale.product?.dealerPrice ?? 0,
            serialNo: (sale.product?.serialNo ?? []) + (sale.serialNo ?? []),
            selectedSerialNo: sale.serialNo,
            discountInPercent: null,
            unit: null,
            variation: _variList,
          );
          getPriceBasedOnPartyType(_ep);
          salesRepo.items.add(_ep);
        }

        //Discount & VAT
        discountInPercentController.text =
            (editSaleValue?.discountPercent ?? 0).toString();
        discountInCashController.text =
            (editSaleValue?.discount ?? 0).toString();

        vatInPercentController.text =
            (editSaleValue?.vatPercent ?? 0).toString();
        vatInCashController.text = (editSaleValue?.vatAmount ?? 0).toString();
        handleUpdatingValues(
          receivedAmount: editSaleValue?.paidAmount?.toString() ?? "0",
          isPercentDiscount: true,
          isPercentTax: true,
        );

        //Payment Type Fields
        selectedPaymentType = editSaleValue?.paymentTypeId?.toInt();

        switch (selectedPaymentType) {
          // Bank  Sale
          case 2:
            {
              selectedBank = editSaleValue?.bankId;
              bankTransactionIDController.text =
                  editSaleValue?.transactionid ?? '';
            }

          // Mobile Banking Sale
          case 4:
            {
              selectedMobileBank = editSaleValue?.bankId;
              mobileBankTransactionIDController.text =
                  editSaleValue?.transactionid ?? '';
            }

          //Loan Sale
          case 5:
            {
              interestInPercentController.text =
                  (editSaleValue?.interestRate ?? 0).toStringAsFixed(2);
              interestInCashController.text =
                  (editSaleValue?.interestAmount ?? 0).toStringAsFixed(2);

              totalLoanAmount = editSaleValue?.dueInstallmentAmount ?? 0;

              numberOfInstallmentController.text =
                  (editSaleValue?.numInstallment ?? 0).toString();
              installmentAmountController.text =
                  (editSaleValue?.installmentAmount ?? 0).toString();

              //Retrive selected days
              if (editSaleValue?.installmentTypeId == 1 ||
                  editSaleValue?.installmentTypeId == 2) {
                for (var _installment in editSaleValue!.dueInstallments!) {
                  selectedDay.addIf(
                    !selectedDay.contains(installmentDaysRepo.installmentDays
                        .firstWhere(
                            (element) => element.id == _installment.dayId)),
                    installmentDaysRepo.installmentDays.firstWhere(
                        (element) => element.id == _installment.dayId),
                  );
                }
              }
              selectedinstallmentType =
                  editSaleValue?.installmentTypeId?.toInt();

              print(selectedinstallmentType);

              var _installmentStartDate = editSaleValue?.dueInstallmentDate;
              if (_installmentStartDate is DateTime) {
                installmentStartDate.text =
                    DateFormat("dd MMM yyyy").format(_installmentStartDate);
              }
              break;
            }
        }
      }
    }
  }
  //-----------Sales Editing Functions----------//

  //-------------Add Sales Form Field Controlelrs--------------//
  final itemState = GlobalKey<FormFieldState<List<TransactionableProduct>>>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  //------Basic Info------//
  late final TextEditingController invoiceNoController =
      TextEditingController();
  late final TextEditingController dateController = TextEditingController();
  late final TextEditingController timeController = TextEditingController();
  late final TextEditingController partyListController =
      TextEditingController();
  late final TextEditingController buyerNameController =
      TextEditingController();
  late final TextEditingController buyerPhoneController =
      TextEditingController();
  //------Basic Info------//

  //------Sale Amounts------//
  late final TextEditingController discountInPercentController =
      TextEditingController();
  late final TextEditingController discountInCashController =
      TextEditingController();

  late final TextEditingController vatInPercentController =
      TextEditingController();
  late final TextEditingController vatInCashController =
      TextEditingController();

  late final TextEditingController receivedAmountController =
      TextEditingController();
  //------Sale Amounts------//

  //------Bank & Mobile banking Payment Info------//
  late final TextEditingController bankTransactionIDController =
      TextEditingController();

  late final TextEditingController mobileBankTransactionIDController =
      TextEditingController();
  //------Bank & Mobile banking Payment Info------//

  //------Cheque Payment Info------//
  late final TextEditingController chequeNumberController =
      TextEditingController();
  late final TextEditingController descriptionController =
      TextEditingController();
  //------Cheque Payment Info------//

  //------Loan Payment Info------//
  late final TextEditingController interestInPercentController =
      TextEditingController();
  late final TextEditingController interestInCashController =
      TextEditingController();

  late final TextEditingController numberOfInstallmentController =
      TextEditingController();
  late final TextEditingController installmentAmountController =
      TextEditingController();

  late final TextEditingController installmentStartDate =
      TextEditingController();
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
  List<String> salesMode = ['Credit', 'Cash'];
  RxString selectedSalesMode = RxString('');
  void handleSalesMode(String value) {
    selectedSalesMode.value = value;
    selectedParty.value = null;
    partyListController.clear();
    buyerNameController.clear();
    buyerPhoneController.clear();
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

    num _grandTotal =
        calculateGrandTotalAmount(discount: _discountAmount, vat: _vatAmount);

    num _dueAmount = calculateDueAmount(
        receivedAmount: _receivedAmount, grandTtl: _grandTotal);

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

  double getPriceBasedOnPartyType(TransactionableProduct product) {
    if (selectedParty.value != null) {
      switch (selectedParty.value!.partyType) {
        case '3':
          return product.salePrice.toDouble();
        case '1':
          return product.purchasePrice.toDouble();
        case '2':
          return product.dealerPrice.toDouble();
        case '4':
          return product.wholesalePrice.toDouble();
        default:
          return product.salePrice.toDouble();
      }
    } else {
      return product.salePrice.toDouble();
    }
  }

  //-----Calculate Discount Amount-----//
  num handleDiscountAmount({
    bool isPercent = false,
    required num subtotal,
  }) {
    num _discountAmount = 0;
    if (isPercent) {
      num _percentDiscount =
          num.tryParse(discountInPercentController.text) ?? 0;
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
      num _cashDiscount = num.tryParse(discountInCashController.text) ?? 0;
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
  Future<void> handleAddingSales({Widget? loadingWidget}) async {
    if (salesRepo.items.isEmpty) {
      showScaffoldToast(
        context: Get.context!,
        message: "Please add an item first",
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
    String _formatedDate = "";
    if (installmentStartDate.text.isNotEmpty) {
      DateTime _installmentStartDateRaw =
          DateFormat("dd MMM yyyy").parse(installmentStartDate.text);
      _formatedDate = DateFormat("dd/MM/yyyy").format(_installmentStartDateRaw);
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
              message: "Please select installment start date",
            );
            return;
          }
          break;
        }

      default:
    }

    Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await salesRepo.addSale(
          saleMode: selectedSalesMode.value,
          partyID: selectedParty.value?.id,
          buyerName: buyerNameController.text,
          buyerPhoneNumber: buyerPhoneController.text,
          userID: userInfoRepo.userInfo!.id!,
          warehouseID: selectedWarehouse,
          saleDate: dateController.text.addTimeWithDate(timeController.text),
          items: salesRepo.items,
          subtotalAmount: subtotalAmount,
          discountInPercent:
              num.tryParse(discountInPercentController.text) ?? 0,
          discountAmount: discountAmount,
          vatInPercent: num.tryParse(vatInPercentController.text) ?? 0,
          vatAmount: vatAmount,
          grandTotal: grandTotal,
          paidAmount: dueAmount < 0 ? grandTotal : paidAmount,
          dueAmount: dueAmount < 0 ? 0 : dueAmount,
          paymentTypeID: selectedPaymentType!,

          //Loan Fields
          interestRate: _interestRate,
          interestAmount: _interestAmount,
          installmentTypeID: _installmentTypeID,
          numberOfInstallment: _numberOfInstallment,
          installmentAmount: _installmentAmount,
          dueInstallmentDate: _formatedDate,
          daysID: _daysID,

          // Bank & Mobile Banking
          bankID: _bankID,
          transactionID: _tranctionID,

          note: descriptionController.text,
          image: image.value,
        );

        if (result != null) {
          if (result["statusCode"] != 201) {
            showScaffoldToast(
              context: Get.context!,
              message: result["message"]?.toString() ?? 'Unknown error',
            );
          } else {
            salesRepo.items.clear();
            salesRepo.updateSalesList();
            productRepo.updateProductList();
            partiesRepo.updatePartiesList();
            dueListRepo.updateDueList();
            _updateDependencies();

            var _saleInvoiceJson = result['message']['data']['sale'];
            SaleData? saleInvoiceModel = SaleData.fromJson(_saleInvoiceJson);

            //TODO:Fix argument passing later
            Get.offNamed(
              'invoice-print-setting',
              arguments: {'invoiceData': saleInvoiceModel},
            );

            /* Get.dialog(
              statusWidget,
              barrierDismissible: false,
            ); */
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }
  //--------Add Sales Function--------//

  //--------Edit Sales Function--------//
  Future<void> handleEditingSales({Widget? loadingWidget}) async {
    if (salesRepo.items.isEmpty) {
      showScaffoldToast(
        context: Get.context!,
        message: "Please add an item first",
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
            if (selectedDay.isEmpty) {
              showScaffoldToast(
                context: Get.context!,
                message: "Please select installment days",
              );
              return;
            } else {
              // ignore: invalid_use_of_protected_member
              _daysID = selectedDay.value;
            }
          }

          //Check if installment amount is entered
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

          //Check if installment start date is selected
          if (installmentStartDate.text.isEmpty) {
            showScaffoldToast(
              context: Get.context!,
              message: "Please select installment start date",
            );
            return;
          }
        }
      default:
    }

    Get.showOverlay(
      asyncFunction: () async {
        //Format Installment Start Date
        String _formatedDate = "";
        if (installmentStartDate.text.isNotEmpty) {
          DateTime _installmentStartDateRaw =
              DateFormat("dd MMM yyyy").parse(installmentStartDate.text);
          _formatedDate =
              DateFormat("dd/MM/yyyy").format(_installmentStartDateRaw);
        }

        Map<String, dynamic>? result = await salesRepo.updateSale(
          saleID: editSaleValue!.id!.toInt(),
          saleMode: selectedSalesMode.value,
          partyID: selectedParty.value!.id,
          buyerName: buyerNameController.text,
          buyerPhoneNumber: buyerPhoneController.text,
          userID: userInfoRepo.userInfo!.id!,
          warehouseID: selectedWarehouse,
          saleDate: dateController.text.addTimeWithDate(timeController.text),
          items: salesRepo.items,
          subtotalAmount: subtotalAmount,
          discountInPercent:
              num.tryParse(discountInPercentController.text) ?? 0,
          discountAmount: discountAmount,
          vatInPercent: num.tryParse(vatInPercentController.text) ?? 0,
          vatAmount: vatAmount,
          grandTotal: grandTotal,
          paidAmount: paidAmount,
          dueAmount: dueAmount,
          paymentTypeID: selectedPaymentType!,

          //Loan Fields
          interestRate: _interestRate,
          interestAmount: _interestAmount,
          installmentTypeID: _installmentTypeID,
          numberOfInstallment: _numberOfInstallment,
          installmentAmount: _installmentAmount,
          dueInstallmentDate: _formatedDate,
          daysID: _daysID,

          bankID: _bankID,
          transactionID: _tranctionID,

          note: descriptionController.text,
          image: image.value,
        );

        if (result != null) {
          if (result["statusCode"] != 200) {
            print(result["message"]);
            showScaffoldToast(
                context: Get.context!, message: '' // result["message"],
                );
          } else {
            salesRepo.items.clear();
            salesRepo.updateSalesList();
            productRepo.updateProductList();
            partiesRepo.updatePartiesList();
            dueListRepo.updateDueList();
            _updateDependencies();

            var _saleInvoiceJson = result['message']['data']['sale'];
            SaleData? saleInvoiceModel = SaleData.fromJson(_saleInvoiceJson);

            //TODO:Fix argument passing later
            Get.offNamed(
              'invoice-print-setting',
              arguments: {'invoiceData': saleInvoiceModel},
            );

            // Get.dialog(
            //   statusWidget,
            //   barrierDismissible: false,
            // );
          }
        }
      },
      loadingWidget: loadingWidget,
    );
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

  @override
  void onInit() async {
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());
    selectedSalesMode.value = salesMode.first;
    selectedProducts(salesRepo.items);
    updateCustomerList();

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

    isEditMode = Get.arguments['isEditMode'] ?? false;

    await getAPIData().then((value) {
      selectedPaymentType = paymentTypeRepo.paymentTypes.first.id;
      selectedinstallmentType = installmentTypeRepo.installmentType.first.id;
      checkIfEditMode(isEditMode);
      update();
    });
    await userInfoRepo.getNextInvoice().then((value) {
      if (value != null && !isEditMode) {
        invoiceNoController.text = value.saleInvoice ?? '';
      }
    });

    super.onInit();
  }

  @override
  void onClose() {
    salesRepo.items.clear();
    super.onClose();
  }
}
