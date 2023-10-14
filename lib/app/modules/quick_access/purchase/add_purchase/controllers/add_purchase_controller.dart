import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:intl/intl.dart';

import 'package:electronics_pos/app/data/business/sales/payment_type/payment_type_model.dart';
import 'package:electronics_pos/app/data/business/sales/payment_type/payment_type_repo.dart';
import 'package:electronics_pos/app/data/products/products/products_repo.dart';
import 'package:electronics_pos/app/data/products/purchase/add_purchase_model.dart';
import 'package:electronics_pos/app/data/products/purchase/purchase_repo.dart';

import '../../../../../data/business/parties/parties_model.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../data/user_info/user_info_repo.dart';
import '../../../../../widgets/common_widgets.dart';

class AddPurchaseController extends GetxController {
  final partiesRepo = PartiesRepoSingleton.instance;
  final productRepo = ProductRepoSingleton.instance;
  final purchaseRepo = PurchaseRepoSingleton.instance;
  final paymentTypeRepo = PaymentTypesRepoSingleton.instance;
  final userInfoRepo = UserInfoRepoSingleton.instance;

  RxBool isLoading = false.obs;
  Future<void> getAPIData() async {
    isLoading(true);
    bool complete = await paymentTypeRepo.getPaymentTypes();
    complete ? isLoading(false) : isLoading(true);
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

  //-----------Selected Option-------------//
  List<Party> supplierList = <Party>[];
  Rx<Party?> selectedParty = Rx<Party?>(null);
  RxList<PurchaseItem> selectedProducts = <PurchaseItem>[].obs;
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
      double cashDiscount = double.parse(
        discountInPercentController.text.isEmpty
            ? "0"
            : discountInPercentController.text,
      );

      double discountInCash = (cashDiscount * subTotalAmount) / 100;
      discountInCashController.text = discountInCash.toString();
      discountAmount(discountInCash);
    } else {
      double cashDiscount = double.parse(
        discountInCashController.text.isEmpty
            ? "0"
            : discountInCashController.text,
      );
      if (cashDiscount > subTotalAmount) {
        discountInPercentController.clear();
        discountInCashController.clear();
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
    await Get.showOverlay(
      asyncFunction: () async {
        Map<String, dynamic>? result = await purchaseRepo.addPurchase(
          partyID: selectedParty.value?.id ?? 0,
          userID: userInfoRepo.userInfo?.id ?? 0,
          paymentTypeID: selectedPaymentType.value?.id ?? 0,
          items: purchaseRepo.items,
          purchaseDate: dateController.text,
          dueDate: DateFormat("dd/MM/yyyy").format(
            DateTime.now().add(
              Duration(days: 15),
            ),
          ),
          totalAmount: calculateTotalAmount(discountAmount.value).toInt(),
          paidAmount: paidAmount.toInt(),
          dueAmount: dueAmount.value.toInt(),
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
    super.onInit();
    selectedMode.value = purchaseMode.first;
    selectedinstallmentFrequency.value = installmentFrequencies.first;

    await getAPIData().then((value) {
      print(paymentTypeRepo.paymentTypes.first.name);
      selectedPaymentType(paymentTypeRepo.paymentTypes.first);

      update();
    });

    //Filtering only the suppliers from all party list
    supplierList = partiesRepo.partiesList
        .where((element) => element.partyType == '1')
        .toList();

    //Get The added item list
    selectedProducts(purchaseRepo.items);

    dateController.text = DateFormat('dd/MM/yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());
  }

  @override
  void onClose() {
    purchaseRepo.items.clear();
    super.onClose();
  }
}
