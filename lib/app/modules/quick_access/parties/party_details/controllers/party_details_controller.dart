import 'package:electronics_pos/app/data/business/parties/parties_model.dart';
import 'package:get/get.dart';

class PartyDetailsController extends GetxController {
  late Party party;

  String getPartyType() {
    switch (party.partyType) {
      case "1":
        return "Supplier";
      case "2":
        return "Dealer";
      case "3":
        return "Retailer";
      case "4":
        return "Wholesaler";
      default:
        return "";
    }
  }

  @override
  void onInit() {
    super.onInit();
    party = Get.arguments['party'];
  }
}
