import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddSalesController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final TextEditingController invoiceNoController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController partyListController = TextEditingController();
  final TextEditingController salesByController = TextEditingController();

  final TextEditingController installmentStartDate = TextEditingController();

  List<String> salesMode = ['Credit', 'Cash'];
  RxString selectedMode = ''.obs;
  //Demo Customers
  List<AcnooDemoCustomer> demoCustomers = [
    AcnooDemoCustomer(
        fullName: 'John Smith', phoneNumber: '123-456-7890', balance: 500),
    AcnooDemoCustomer(
        fullName: 'Emily Johnson', phoneNumber: '987-654-3210', balance: 1000),
    AcnooDemoCustomer(
        fullName: 'Michael Williams',
        phoneNumber: '555-555-5555',
        balance: 750),
    AcnooDemoCustomer(
        fullName: 'Jessica Brown', phoneNumber: '222-333-4444', balance: 1200),
    AcnooDemoCustomer(
        fullName: 'Daniel Davis', phoneNumber: '888-999-0000', balance: 300),
    AcnooDemoCustomer(
        fullName: 'Sarah Miller', phoneNumber: '777-888-9999', balance: 850),
    AcnooDemoCustomer(
        fullName: 'David Wilson', phoneNumber: '444-555-6666', balance: 620),
    AcnooDemoCustomer(
        fullName: 'Olivia Anderson',
        phoneNumber: '111-222-3333',
        balance: 1600),
    AcnooDemoCustomer(
        fullName: 'James Jackson', phoneNumber: '666-777-8888', balance: 450),
    AcnooDemoCustomer(
        fullName: 'Sophia Taylor', phoneNumber: '555-666-7777', balance: 900),
    AcnooDemoCustomer(
        fullName: 'Liam Garcia', phoneNumber: '333-444-5555', balance: 1100),
    AcnooDemoCustomer(
        fullName: 'Isabella Hernandez',
        phoneNumber: '777-888-9999',
        balance: 700),
    AcnooDemoCustomer(
        fullName: 'Noah Martinez', phoneNumber: '222-333-4444', balance: 1300),
    AcnooDemoCustomer(
        fullName: 'Emma Smith', phoneNumber: '888-999-0000', balance: 400),
    AcnooDemoCustomer(
        fullName: 'Ava Johnson', phoneNumber: '444-555-6666', balance: 750),
    AcnooDemoCustomer(
        fullName: 'Mia Williams', phoneNumber: '111-222-3333', balance: 950),
    AcnooDemoCustomer(
        fullName: 'Sophia Davis', phoneNumber: '666-777-8888', balance: 600),
    AcnooDemoCustomer(
        fullName: 'Olivia Martinez',
        phoneNumber: '555-666-7777',
        balance: 1200),
    AcnooDemoCustomer(
        fullName: 'Liam Anderson', phoneNumber: '333-444-5555', balance: 850),
    AcnooDemoCustomer(
        fullName: 'Ethan Taylor', phoneNumber: '777-888-9999', balance: 1100),
  ];
  Rx<AcnooDemoCustomer> selectedCustomer =
      AcnooDemoCustomer(fullName: '', balance: 0.00, phoneNumber: '').obs;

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

  List<String> paymentType = [
    "Cash",
    "Loan",
    "Mobile Banking ",
    "Bank",
    "Cheque",
  ];
  RxString selectedPaymentType = ''.obs;

  List<String> installmentFrequencies = [
    'Weekly',
    'Monthly',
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

  @override
  void onInit() {
    super.onInit();
    selectedMode.value = salesMode.first;
    selectedPaymentType.value = paymentType.first;
    selectedinstallmentFrequency.value = installmentFrequencies.first;
  }
}

class AcnooDemoCustomer {
  final String fullName;
  final String? phoneNumber;
  final double? balance;

  AcnooDemoCustomer({required this.fullName, this.phoneNumber, this.balance});
}
