import 'package:get/get.dart';

class ConfirmTopupController extends GetxController {
  late MapEntry<String, String> operator;
  late int rechargeAmount;
  late String topUpType;
  late double newTopUpBalance;

  @override
  void onInit() {
    super.onInit();

    operator = Get.arguments['operator'];
    rechargeAmount = Get.arguments['rechargeAmount'];
    topUpType = Get.arguments['topUpType'];
    newTopUpBalance = Get.arguments['newTopUpBalance'];
  }
}
