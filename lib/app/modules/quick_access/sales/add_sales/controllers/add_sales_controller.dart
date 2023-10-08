import 'package:electronics_pos/app/data/business/parties/parties_model.dart';
import 'package:electronics_pos/app/data/business/sales/payment_type/payment_type_repo.dart';

import '../../../../../data/business/sales/installment_days/days_repo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../../data/business/parties/parties_repo.dart';

class AddSalesController extends GetxController {
  final partiesRepo = PartiesRepoSingleton.instance;
  final installmentDaysRepo = InstallmentDaysRepoSingleton.instance;
  final paymentTypeRepo = PaymentTypesRepoSingleton.instance;

  //--------Get API Data---------//
  RxBool isLoading = false.obs;
  Future<void> getAPIData() async {
    isLoading(true);
    bool complete = await partiesRepo.getPartiesList() &&
        await installmentDaysRepo.getInstallmentDays() &&
        await paymentTypeRepo.getPaymentTypes();
    complete ? isLoading(false) : isLoading(true);
  }

  List<String> salesMode = ['Credit', 'Cash'];
  RxString selectedMode = ''.obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final TextEditingController invoiceNoController = TextEditingController();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();
  final TextEditingController partyListController = TextEditingController();
  final TextEditingController salesByController = TextEditingController();
  final TextEditingController installmentStartDate = TextEditingController();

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

  List<String> installmentFrequencies = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];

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

  //---------Selected Options----------//
  Rx<Party?> selectedParty = Rx<Party?>(null);
  RxString selectedPaymentType = ''.obs;
  RxString selectedinstallmentFrequency = ''.obs;

  @override
  void onInit() async {
    super.onInit();
    selectedMode.value = salesMode.first;
    selectedPaymentType.value = paymentType.first;
    selectedinstallmentFrequency.value = installmentFrequencies.first;
    await getAPIData().then((value) => update());

    dateController.text = DateFormat('dd MMM yyyy').format(DateTime.now());
    timeController.text = DateFormat('hh:mm a').format(DateTime.now());
  }
}
