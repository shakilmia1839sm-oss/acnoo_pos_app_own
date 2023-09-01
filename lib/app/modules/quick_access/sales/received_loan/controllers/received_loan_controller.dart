import 'package:get/get.dart';

import '../../../../../data/customer_demo.dart';

class ReceivedLoanController extends GetxController {
  //Demo Customers
  final List<AcnooDemoCustomer> customerList =
      AcnooDemoCustomerList.demoCustomers;
  Rx<AcnooDemoCustomer> selectedCustomer =
      AcnooDemoCustomer(fullName: '', role: '', balance: 0.00, phoneNumber: '')
          .obs;

  List<String> paymentType = [
    "Cash",
    "Loan",
    "Mobile Banking ",
    "Bank",
    "Cheque",
  ];
  RxString selectedPaymentType = ''.obs;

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

  @override
  void onInit() {
    super.onInit();
    selectedPaymentType.value = paymentType.first;
  }
}
