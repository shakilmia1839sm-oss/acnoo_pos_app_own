import 'package:electronics_pos/app/data/customer_demo.dart';
import 'package:get/get.dart';

class PartyDetailsController extends GetxController {
  late AcnooDemoCustomer customer;

  @override
  void onInit() {
    super.onInit();
    customer = Get.arguments['customer'];
  }
}
