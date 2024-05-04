import 'package:get/get.dart';

class LedgerDetailsController extends GetxController {

  @override
  void onInit() {
    print(Get.arguments['partyId']);
    super.onInit();
  }

}
