import 'dart:io';

import 'package:electronics_pos/app/data/business/parties/parties_model.dart'
    as partiesModel;
import 'package:electronics_pos/app/data/business/sales/installment_days/days_model.dart';
import 'package:electronics_pos/app/data/business/sales/installment_type/installment_type_model.dart';
import 'package:electronics_pos/app/data/business/sales/installment_type/installment_type_repo.dart';
import 'package:electronics_pos/app/data/business/sales/payment_type/payment_type_repo.dart';
import 'package:electronics_pos/app/data/business/sales/sale/sales_list_model.dart';
import 'package:electronics_pos/app/data/user_info/user_info_repo.dart';
import 'package:electronics_pos/app/shared_controller/image_picker_controller.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../../../../data/business/sales/installment_days/days_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/business/sales/payment_type/payment_type_model.dart';
import '../../../../../data/business/sales/sale/sales_repo.dart';
import '../../../../../data/products/products/products_repo.dart';
import '../../../../../data/products/purchase/add_purchase_model.dart';
import '../../../../../data/products/warehouse/warehouse_repo.dart';
import '../../../../../widgets/common_widgets.dart';

class AddSalesController extends GetxController {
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

  final partiesRepo = PartiesRepoSingleton.instance;
  final productRepo = ProductRepoSingleton.instance;
  final installmentDaysRepo = InstallmentDaysRepoSingleton.instance;
  final installmentTypeRepo = InstallmentTypeRepoSingleton.instance;
  final paymentTypeRepo = PaymentTypesRepoSingleton.instance;
  final warehouseRepo = WarehouseRepoSingleton.instance;
  final salesRepo = SalesRepoSingleton.instance;
  final userInfoRepo = UserInfoRepoSingleton.instance;

  //--------Get API Data---------//
  RxBool isLoading = false.obs;
  Future<void> getAPIData() async {
    isLoading(true);
    bool complete = await partiesRepo.getPartiesList() &&
        await installmentDaysRepo.getInstallmentDays() &&
        await paymentTypeRepo.getPaymentTypes() &&
        await installmentTypeRepo.getInstallmentType();
    complete ? isLoading(false) : isLoading(true);
  }

  bool isEditMode = false;
  SaleData? editSaleValue;

  Future<void> checkIfEditMode(bool mode) async {
    if (mode) {
      // If in edit mode, try to get the value associated with the key
      var argumentValue = Get.arguments?["editSalesValue"];

      // Check if the argumentValue is not null and is of type Product
      if (argumentValue != null && argumentValue is SaleData) {
        editSaleValue = argumentValue;

        selectedSalesMode(editSaleValue?.creditCash);
        if (editSaleValue?.creditCash == "Cash") {
          buyerNameController.text = editSaleValue?.party?.name ?? '';
          buyerPhoneController.text = editSaleValue?.party?.phone ?? '';
        }

        invoiceNoController.text = editSaleValue?.invoice ?? '';

        var purchaseDate = DateTime.parse(editSaleValue?.saleDate ?? '');
        dateController.text = DateFormat("dd/MM/yyyy").format(purchaseDate);

        selectedParty(
          partiesRepo.partiesList
              .firstWhere((element) => element.id == editSaleValue?.partyId),
        );
        partyListController.text = editSaleValue?.party?.name ?? '';

        //Selected Warehouse
        selectedWarehouse = editSaleValue?.warehouseId;

        totalAmount(editSaleValue?.totalAmount?.toDouble());
        receivedAmountController.text =
            (editSaleValue?.paidAmount ?? 0).toString();
        paidAmount(editSaleValue?.paidAmount?.toDouble());

        isReceived(editSaleValue?.paidAmount == editSaleValue?.totalAmount);

        dueAmount(editSaleValue?.dueAmount?.toDouble());

        //Retrive Added Items
        for (var sale in editSaleValue!.saleDetails!) {
          //Getting the selected product's unit
          // Unit? unitData = purchase.product?.unitId != null
          //     ? unitRepo.units.firstWhere(
          //         (element) => element.id == purchase.product!.unitId!)
          //     : null;

          // product.Unit? foundUnit = unitData != null
          //     ? product.Unit(id: unitData.id, name: unitData.name)
          //     : null;

          //Adding Product to list
          salesRepo.items.add(
            PurchaseItem(
              productId: "${sale.product?.id ?? 0}",
              productName: sale.product?.name ?? '',
              quantity: "${sale.quantity}",
              freeQuantity: "${sale.freeQuantity}",
              purchasePrice: "${sale.purchasePrice}",
              salePrice: "${sale.salePrice}",

              //TODO:Need to fix this after api update
              wholesalePrice: "0", //"${sale}",
              dealerPrice: "0", //"${sale.dealerPrice}",
              serialNo: sale.serialNo,
              discountInPercent: null,
              unit: null,
            ),
          );
        }

        discountInPercentController.text =
            (editSaleValue?.discountPercent ?? 0).toString();
        discountInCashController.text =
            (editSaleValue?.discount ?? 0).toString();
        handleDiscountField(
          subTotalAmount: calculateSubtotalAmount(),
          isPercent: true,
        );
      }
    }
  }

  List<String> salesMode = ['Credit', 'Cash'];

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  //-------------Add Sales Form Field Controlelrs--------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController invoiceNoController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController partyListController = TextEditingController();
  final TextEditingController buyerNameController = TextEditingController();
  final TextEditingController buyerPhoneController = TextEditingController();
  final TextEditingController salesByController = TextEditingController();

  final TextEditingController installmentDate = TextEditingController();
  final TextEditingController interestInPercentController =
      TextEditingController();
  final TextEditingController interestInCashController =
      TextEditingController();

  final TextEditingController numberOfInstallmentController =
      TextEditingController();

  final TextEditingController installmentAmountController =
      TextEditingController();

  final TextEditingController installmentStartDate = TextEditingController();

  final TextEditingController receivedAmountController =
      TextEditingController();
  final TextEditingController discountInPercentController =
      TextEditingController();
  final TextEditingController discountInCashController =
      TextEditingController();

  final TextEditingController descriptionController = TextEditingController();

  //Demo Sellers
  List<String> sellerNames = [
    'Jessica Miller',
    'Alex Johnson',
    'Michael Brown',
    'Emily Davis',
    'David Wilson',
  ];

  //if Received
  RxBool isReceived = false.obs;

  //Drawer Settings
  Map<String, Map<String, RxBool>> drawerSettings = {
    'Transaction Header': {
      'Invoice No': true.obs,
      'Date': true.obs,
      'Time on Transaction': false.obs,
      'Parties name of billing': true.obs,
      'Sales By': true.obs,
      'Description': true.obs,
      'Image': true.obs,
    },
    'Items Section': {
      'Item Name': true.obs,
      'Item Price': true.obs,
      'Quantity': false.obs,
      'Free Items': false.obs,
      'Discount': true.obs,
      'Tax': true.obs,
    },
    'Taxes, Discount & Total': {
      'Discount': true.obs,
      'Tax': true.obs,
    },
    'Loan': {
      "Interest": true.obs,
      "Number of installment": true.obs,
      "Amount of Installment": true.obs,
      "Collect": true.obs,
      "Installment Start Date": true.obs,
    }
  };

  //Salable Customer's List
  List<partiesModel.Party> customerList = <partiesModel.Party>[];
  void getCustomerList() {
    customerList = partiesRepo.partiesList
        .where((element) => element.partyType != "1")
        .toList();
  }

  //---------Selected Options----------//
  RxString selectedSalesMode = ''.obs;
  Rx<partiesModel.Party?> selectedParty = Rx<partiesModel.Party?>(null);

  Rx<InstallmentType?> selectedinstallmentType = Rx<InstallmentType?>(null);
  RxList<PurchaseItem> selectedProducts = <PurchaseItem>[].obs;
  int? selectedWarehouse;
  Rx<PaymentType?> selectedPaymentType = Rx<PaymentType?>(null);

  RxDouble dueAmount = RxDouble(0.0);
  RxDouble discountAmount = RxDouble(0.00);
  RxDouble totalAmount = RxDouble(0.00);
  RxDouble paidAmount = RxDouble(0.00);

  int calculateSubtotalAmount() {
    return selectedProducts.fold(
      0,
      (previousValue, element) =>
          previousValue +
          (double.parse(element.salePrice) * int.parse(element.quantity))
              .toInt(),
    );
  }

  int calculateTotalQty() {
    return selectedProducts.fold(
      0,
      (previousValue, element) => previousValue + int.parse(element.quantity),
    );
  }

  void handleDiscountField({
    required int subTotalAmount,
    bool isPercent = true,
  }) {
    if (isPercent) {
      double percentDiscount = double.parse(
        discountInPercentController.text.isEmpty
            ? "0"
            : discountInPercentController.text,
      );

      if (subTotalAmount == 0) {
        discountInCashController.text = "0";
        discountAmount(0);
      } else {
        double discountInCash = (percentDiscount * subTotalAmount) / 100;
        discountInCashController.text = discountInCash.toString();
        discountAmount(discountInCash);
      }
    } else {
      double cashDiscount = double.parse(
        discountInCashController.text.isEmpty
            ? "0"
            : discountInCashController.text,
      );

      if (subTotalAmount == 0) {
        discountInPercentController.text = "0";
        discountInCashController.text = "0";
        showScaffoldToast(
          context: Get.context!,
          message: "Subtotal amount is zero. Cannot calculate discount.",
        );
      } else if (cashDiscount > subTotalAmount) {
        discountInPercentController.clear();
        discountInCashController.clear();
        discountAmount(0);
        showScaffoldToast(
          context: Get.context!,
          message: "Enter a valid discount",
        );
      } else {
        double discountInPercent = (cashDiscount / subTotalAmount) * 100;
        discountInPercentController.text = discountInPercent.toStringAsFixed(2);
        discountAmount(cashDiscount);
      }
    }
  }

  double calculateTotalAmount(double discount) {
    final double totalAmount = calculateSubtotalAmount() - discount;
    return totalAmount;
  }

  void calculateDueAmount(double receivedAmount) {
    final double totalAmount = calculateTotalAmount(discountAmount.value);
    final double tmpDueAmount = totalAmount - receivedAmount;
    dueAmount(tmpDueAmount);
  }

  //--------Selected Loan Options--------//
  RxDouble interestAmount = RxDouble(0.00);
  void handleInterestField({
    required double loanAmount,
    bool isPercent = true,
  }) {
    if (isPercent) {
      double cashInterest = double.parse(
        interestInPercentController.text.isEmpty
            ? "0"
            : interestInPercentController.text,
      );
      if (cashInterest > 100) {
        interestInPercentController.clear();
        interestInCashController.clear();
        showScaffoldToast(
          context: Get.context!,
          message: "Enter a valid interest percentage",
        );
      } else {
        double interestInCash = (cashInterest * loanAmount) / 100;

        interestInCashController.text = interestInCash.toString();
        interestAmount(interestInCash);
      }
    } else {
      double percentInterest = double.parse(
        interestInCashController.text.isEmpty
            ? "0"
            : interestInCashController.text,
      );

      if (percentInterest > loanAmount) {
        interestInPercentController.clear();
        interestInCashController.clear();
        showScaffoldToast(
          context: Get.context!,
          message: "Enter a valid interest",
        );
      } else {
        double interestInPercent = (percentInterest / loanAmount) * 100;

        interestInPercentController.text = interestInPercent.toString();
        interestAmount(interestInPercent);
      }
    }
  }

  void calculateInstallment({
    required double totalLoanAmount,
    bool countInstallment = true,
  }) {
    double installmentAmount;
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
      installmentAmount = double.parse(targetController.text);
    } catch (e) {
      // Handle the case where the input cannot be parsed as a double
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
      double numOfInstallment = (totalLoanAmount / installmentAmount);
      numberOfInstallmentController.text = (numOfInstallment.ceil()).toString();
    } else {
      double installmentInCash = (totalLoanAmount / installmentAmount);
      installmentAmountController.text = installmentInCash.toStringAsFixed(2);
    }
  }

  RxList<Day> selectedDay = <Day>[].obs;

  void addInstallmentDays({required Day day, required String installmentType}) {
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
  Future<void> handleAddingSales({
    Widget? loadingWidget,
    required Widget statusWidget,
  }) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    if (!hasConnection) {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection!',
      );
      return;
    }

    int? installmentTypeID;
    int? numInstallment;
    num? installmentAmount;
    String? dueInstallmentDate;
    List<Day>? daysID;
    int? duePaymentStatus = dueAmount.value > 0 ? 1 : null;
    if (selectedPaymentType.value?.name == "Loan") {
      installmentTypeID = selectedinstallmentType.value?.id;
      numInstallment = int.tryParse(numberOfInstallmentController.text);
      installmentAmount = num.tryParse(installmentAmountController.text);
      duePaymentStatus = 2;
      dueInstallmentDate = installmentStartDate.text;
      daysID = selectedDay;
    }
    Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await salesRepo.addSale(
          saleMode: selectedSalesMode.value,
          partyID: selectedParty.value?.id,
          buyerName: buyerNameController.text,
          buyerPhoneNumber: buyerPhoneController.text,
          userID: userInfoRepo.userInfo!.id!,
          saleDate: dateController.text,
          items: salesRepo.items,
          totalAmount: calculateTotalAmount(discountAmount.value).toInt(),
          discountInPercent: num.tryParse(
            discountInPercentController.text.isEmpty
                ? "0"
                : discountInPercentController.text,
          ),
          discount: discountAmount.value,
          paidAmount: paidAmount.value.toInt(),
          dueAmount: dueAmount.value.toInt(),
          paymentTypeID: selectedPaymentType.value!.id,
          warehouseID: selectedWarehouse,

          //Loan Related Fields
          installmentTypeID: installmentTypeID,
          numberOfInstallments: numInstallment,
          installmentAmount: installmentAmount,
          daysID: daysID,
          dueInstallmentDate: dueInstallmentDate,

          duePaymentStatus: duePaymentStatus,
          note: descriptionController.text.isEmpty
              ? null
              : descriptionController.text,
          image: image.value,
        );
        if (result != null) {
          if (result['statusCode'] != 201) {
            showScaffoldToast(
              context: Get.context!,
              message: result["message"],
            );
          } else {
            salesRepo.items.clear();
            salesRepo.updateSalesList();
            productRepo.updateProductList();
            partiesRepo.updatePartiesList();
            Get.dialog(
              statusWidget,
              barrierDismissible: false,
            );
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }

  //--------Edit Sales Function--------//
  Future<void> handleEditingSales({
    Widget? loadingWidget,
    required Widget statusWidget,
  }) async {
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    if (!hasConnection) {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection!',
      );
      return;
    }

    int? installmentTypeID;
    int? numInstallment;
    num? installmentAmount;
    String? dueInstallmentDate;
    List<Day>? daysID;
    int? duePaymentStatus = dueAmount.value > 0 ? 1 : null;
    if (selectedPaymentType.value?.name == "Loan") {
      installmentTypeID = selectedinstallmentType.value?.id;
      numInstallment = int.tryParse(numberOfInstallmentController.text);
      installmentAmount = num.tryParse(installmentAmountController.text);
      duePaymentStatus = 2;
      dueInstallmentDate = installmentStartDate.text;
      daysID = selectedDay;
    }
    Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await salesRepo.updateSale(
          saleID: editSaleValue!.id!,
          saleMode: selectedSalesMode.value,
          partyID: selectedParty.value?.id,
          buyerName: buyerNameController.text,
          buyerPhoneNumber: buyerPhoneController.text,
          userID: userInfoRepo.userInfo!.id!,
          saleDate: dateController.text,
          items: salesRepo.items,
          totalAmount: calculateTotalAmount(discountAmount.value).toInt(),
          discountInPercent: num.tryParse(
            discountInPercentController.text.isEmpty
                ? "0"
                : discountInPercentController.text,
          ),
          discount: discountAmount.value,
          paidAmount: paidAmount.value.toInt(),
          dueAmount: dueAmount.value.toInt(),
          paymentTypeID: selectedPaymentType.value!.id,
          warehouseID: selectedWarehouse,

          //Loan Related Fields
          installmentTypeID: installmentTypeID,
          numberOfInstallments: numInstallment,
          installmentAmount: installmentAmount,
          daysID: daysID,
          dueInstallmentDate: dueInstallmentDate,

          duePaymentStatus: duePaymentStatus,
          note: descriptionController.text.isEmpty
              ? null
              : descriptionController.text,
          image: image.value,
        );
        if (result != null) {
          if (result['statusCode'] != 426) {
            showScaffoldToast(
              context: Get.context!,
              message: result["message"],
            );
          } else {
            salesRepo.items.clear();
            salesRepo.updateSalesList();
            productRepo.updateProductList();
            partiesRepo.updatePartiesList();
            Get.dialog(
              statusWidget,
              barrierDismissible: false,
            );
          }
        }
      },
      loadingWidget: loadingWidget,
    );
  }

  @override
  void onInit() async {
    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());
    selectedSalesMode.value = salesMode.first;
    selectedProducts(salesRepo.items);

    isEditMode = Get.arguments['isEditMode'] ?? false;

    await getAPIData().then((value) {
      selectedPaymentType(paymentTypeRepo.paymentTypes.first);
      selectedinstallmentType(installmentTypeRepo.installmentType.first);
      getCustomerList();
      update();
    });

    checkIfEditMode(isEditMode).then((value) => update());

    super.onInit();
  }

  @override
  void onClose() {
    salesRepo.items.clear();
    super.onClose();
  }
}
