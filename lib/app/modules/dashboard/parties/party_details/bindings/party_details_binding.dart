import 'package:get/get.dart';

import '../controllers/party_details_controller.dart';

class PartyDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PartyDetailsController>(
      () => PartyDetailsController(),
    );
  }
}
