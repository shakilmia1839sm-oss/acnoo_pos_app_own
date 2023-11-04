import 'package:electronics_pos/app/data/products/purchase/purchase_list_model.dart';
import 'package:electronics_pos/app/data/products/warehouse/warehouse_model.dart';
import 'package:electronics_pos/app/data/products/warehouse/warehouse_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:intl/intl.dart';

import 'package:electronics_pos/app/data/business/sales/payment_type/payment_type_model.dart';
import 'package:electronics_pos/app/data/business/sales/payment_type/payment_type_repo.dart';
import 'package:electronics_pos/app/data/products/products/products_repo.dart';
import 'package:electronics_pos/app/data/products/purchase/add_purchase_model.dart';
import 'package:electronics_pos/app/data/products/purchase/purchase_repo.dart';

import '../../../../../data/business/parties/parties_model.dart'
    as partiesModel;
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/products/units/units_model.dart';
import '../../../../../data/products/units/units_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import 'package:electronics_pos/app/data/products/products/products_model.dart'
    as product;

class AddPurchaseController extends GetxController {
  final partiesRepo = PartiesRepoSingleton.instance;
  final productRepo = ProductRepoSingleton.instance;
  final purchaseRepo = PurchaseRepoSingleton.instance;
  final paymentTypeRepo = PaymentTypesRepoSingleton.instance;
  final userInfoRepo = UserInfoRepoSingleton.instance;
  final unitRepo = UnitRepositorySingleton.instance;
  final warehouseRepo = WarehouseRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getAPIData() async {
    isLoading(true);
    bool complete = await paymentTypeRepo.getPaymentTypes();
    complete ? isLoading(false) : isLoading(true);
  }

  bool isEditMode = false;
  Purchase? editPurchaseValue;

  Future<void> checkIfEditMode(bool mode) async {
    if (mode) {
      // If in edit mode, try to get the value associated with the key
      var argumentValue = Get.arguments?["editPurchaseValue"];

      // Check if the argumentValue is not null and is of type Product
      if (argumentValue != null && argumentValue is Purchase) {
        editPurchaseValue = argumentValue;

        invoiceNoController.text = editPurchaseValue?.invoice ?? '';

        var purchaseDate =
            DateTime.parse(editPurchaseValue?.purchaseDate ?? '');
        dateController.text = DateFormat("dd/MM/yyyy").format(purchaseDate);

        selectedParty(
          partiesRepo.partiesList.firstWhere(
              (element) => element.id == editPurchaseValue?.partyId),
        );
        partyListController.text = editPurchaseValue?.party?.name ?? '';

        //Selected Warehouse
        selectedWarehouse(
          editPurchaseValue?.warehouseId != null
              ? warehouseRepo.warehouseList.firstWhere(
                  (element) => element.id == editPurchaseValue?.warehouseId)
              : null,
        );

        totalAmount(editPurchaseValue?.totalAmount?.toDouble());
        receivedAmountController.text =
            (editPurchaseValue?.paidAmount ?? 0).toString();
        paidAmount(editPurchaseValue?.paidAmount?.toDouble());

        print(paidAmount);

        isReceived(
            editPurchaseValue?.paidAmount == editPurchaseValue?.totalAmount);

        dueAmount(editPurchaseValue?.dueAmount?.toDouble());

        //Retrive Added Items
        for (var purchase in editPurchaseValue!.purchaseDetails!) {
          //Getting the selected product's unit
          Unit? unitData = purchase.product?.unitId != null
              ? unitRepo.units.firstWhere(
                  (element) => element.id == purchase.product!.unitId!)
              : null;

          product.Unit? foundUnit = unitData != null
              ? product.Unit(id: unitData.id, name: unitData.name)
              : null;

          //Adding Product to list
          purchaseRepo.items.add(
            PurchaseItem(
              productId: "${purchase.product?.id ?? 0}",
              productName: purchase.product?.name ?? '',
              quantity: "${purchase.quantity}",
              freeQuantity: "${purchase.freeQuantity}",
              purchasePrice: "${purchase.purchasePrice}",
              salePrice: "${purchase.salePrice}",
              wholesalePrice: "${purchase.wholesalePrice}",
              dealerPrice: "${purchase.dealerPrice}",
              serialNo: purchase.serialNo,
              discountInPercent: purchase.product?.discountPercent,
              unit: foundUnit,
            ),
          );
        }

        discountInCashController.text =
            (editPurchaseValue?.discount ?? 0).toString();
        discountInPercentController.text =
            (editPurchaseValue?.discountPercent ?? 0).toString();
        handleDiscountField(
          subTotalAmount: calculateSubtotalAmount(),
          isPercent: false,
        );
      }
    }
  }

  //-----------Form Field's Controller-----------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController invoiceNoController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController partyListController = TextEditingController();
  final TextEditingController discountInCashController =
      TextEditingController();
  final TextEditingController discountInPercentController =
      TextEditingController();

  final TextEditingController receivedAmountController =
      TextEditingController();

  final TextEditingController dueDateController = TextEditingController();

  final TextEditingController installmentStartDate = TextEditingController();

  List<String> purchaseMode = ['Credit', 'Cash'];
  RxString selectedMode = ''.obs;

  //if Received
  RxBool isReceived = false.obs;

  List<String> installmentFrequencies = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];

  RxString selectedinstallmentFrequency = ''.obs;

  Map<int, String> weekday = {
    1: 'Sun',
    2: 'Mon',
    3: 'Tue',
    4: 'Wed',
    5: 'Thu',
    6: 'Fri',
    7: 'Sat',
  };
  Map<int, String> months = {
    1: 'Jan',
    2: 'Feb',
    3: 'Mar',
    4: 'Apr',
    5: 'May',
    6: 'Jun',
    7: 'Jul',
    8: 'Aug',
    9: 'Sep',
    10: 'Oct',
    11: 'Nov',
    12: 'Dec',
  };

  //Drawer Settings
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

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

  List<partiesModel.Party> supplierList = <partiesModel.Party>[];
  void getSupplierList() {
    //Filtering only the suppliers from all party list
    supplierList = partiesRepo.partiesList
        .where((element) => element.partyType == '1')
        .toList();
  }

  //-----------Selected Option-------------//
  Rx<partiesModel.Party?> selectedParty = Rx<partiesModel.Party?>(null);
  RxList<PurchaseItem> selectedProducts = <PurchaseItem>[].obs;
  Rx<PaymentType?> selectedPaymentType = Rx<PaymentType?>(null);
  Rx<Warehouse?> selectedWarehouse = Rx<Warehouse?>(null);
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
        discountInPercentController.text = discountInPercent.toString();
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

  Future<void> handleAddPurchase(
      {Widget? loadingWidget, required Widget statusWidget}) async {
    // print('called');
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    if (!hasConnection) {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection!',
      );
      return;
    }
    Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await purchaseRepo.addPurchase(
          partyID: selectedParty.value?.id ?? 0,
          userID: userInfoRepo.userInfo?.id ?? 0,
          paymentTypeID: selectedPaymentType.value?.id ?? 0,
          items: purchaseRepo.items,
          purchaseDate: dateController.text,
          dueDate: dueDateController.text,
          discountAmount: discountInCashController.text,
          discountInPercent: discountInPercentController.text,
          totalAmount: calculateTotalAmount(discountAmount.value).toInt(),
          paidAmount: paidAmount.toInt(),
          dueAmount: dueAmount.value.toInt(),
          warehouseID: selectedWarehouse.value?.id,
        );
        if (result != null) {
          if (result['statusCode'] != 201) {
            print(result["message"]);
            showScaffoldToast(
              context: Get.context!,
              message: result["message"],
            );
          } else {
            purchaseRepo.items.clear();
            purchaseRepo.updatePurchaseList();
            productRepo.updateProductList();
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

  Future<void> handleEditPurchase(
      {Widget? loadingWidget, required Widget statusWidget}) async {
    // print('called');
    bool hasConnection = await InternetConnectionChecker().hasConnection;

    if (!hasConnection) {
      showScaffoldToast(
        context: Get.context!,
        message: 'No internet connection!',
      );
      return;
    }
    Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await purchaseRepo.updatePurchase(
          purchaseID: editPurchaseValue!.id!,
          partyID: selectedParty.value?.id ?? 0,
          userID: userInfoRepo.userInfo?.id ?? 0,
          paymentTypeID: selectedPaymentType.value?.id ?? 0,
          items: purchaseRepo.items,
          purchaseDate: dateController.text,
          dueDate: dueDateController.text,
          discountAmount: discountInCashController.text,
          discountInPercent: discountInPercentController.text,
          totalAmount: calculateTotalAmount(discountAmount.value).toInt(),
          paidAmount: paidAmount.toInt(),
          dueAmount: dueAmount.value.toInt(),
          warehouseID: selectedWarehouse.value?.id,
        );
        if (result != null) {
          print(result["statusCode"]);
          if (result['statusCode'] != 426) {
            showScaffoldToast(
              context: Get.context!,
              message: result['message']?['message'],
            );
          } else {
            print(result["statusCode"]);
            purchaseRepo.items.clear();
            purchaseRepo.updatePurchaseList();
            productRepo.updateProductList();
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

    selectedMode.value = purchaseMode.first;
    selectedinstallmentFrequency.value = installmentFrequencies.first;
    isEditMode = Get.arguments['isEditMode'] ?? false;

    await getAPIData().then((value) {
      print(paymentTypeRepo.paymentTypes.first.name);
      selectedPaymentType(paymentTypeRepo.paymentTypes.first);

      update();
    });

    getSupplierList();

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
