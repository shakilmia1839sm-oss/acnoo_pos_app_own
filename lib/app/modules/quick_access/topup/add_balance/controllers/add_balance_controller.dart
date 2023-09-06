import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AddBalanceController extends GetxController {
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  final TextEditingController balanceController = TextEditingController();
  final TextEditingController transactionIDController = TextEditingController();
  final TextEditingController noteController = TextEditingController();

  final GetStorage box = GetStorage();

  List<String> paymentType = [
    "Cash",
    "Loan",
    "Mobile Banking ",
    "Bank",
    "Cheque",
  ];
  RxString selectedPaymentType = ''.obs;

  Map<String, String> bankDetails = {
    'Account Name': 'Shaidul Islam',
    'Account Number': '123642154565444',
    'Branch': 'Dhaka',
    'Routing Number': '326514214',
  };

  Future<void> handleSubmit(Widget dialogWidget) async {
    if (formkey.currentState!.validate()) {
      await box
          .write('topUpBalance', double.parse(balanceController.text))
          .then((value) => Get.dialog(dialogWidget, barrierDismissible: false));
    }
  }

  @override
  void onInit() {
    super.onInit();
    selectedPaymentType.value = paymentType.first;
  }
}

class AddBalanceValidator {
  static String? balanceValidator(String? value) {
    try {
      double balance = double.parse(value ?? '0.00');
      if (balance <= 999) {
        return 'Minimum add balance limit is 1000';
      }
    } catch (e) {
      return 'Balance cannot be empty';
    }
    return null;
  }

  static String? transactionIDValidator(String? value) {
    try {} catch (e) {
      return 'Transaction ID cannot be empty';
    }
    return null;
  }
}
