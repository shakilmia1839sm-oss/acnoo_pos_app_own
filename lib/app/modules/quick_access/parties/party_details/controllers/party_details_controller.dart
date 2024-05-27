import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../data/business/parties/parties_model.dart' as pm;
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../widgets/common_widgets.dart';

class PartyDetailsController extends GetxController {
  final partiesRepo = PartiesRepoSingleton.instance;

  String getPartyType() {
    switch (party?.partyType) {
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

  pm.Party? party;

  Future<void> getParty(int? partyID) async {
    if (partyID == null) return;

    var _party = partiesRepo.partiesList.firstWhereOrNull(
      (element) => element?.id == partyID,
    );

    party = _party;
  }

  Future<void> handleCall(String? phoneNumber) async {
    if (phoneNumber != null && phoneNumber.isNotEmpty) {
      Uri uri = Uri(scheme: 'tel', path: phoneNumber);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'No email address added!',
      );
    }
  }

  Future<void> handleSMS(String? phoneNumber) async {
    if (phoneNumber != null && phoneNumber.isNotEmpty) {
      Uri uri = Uri(scheme: 'sms', path: phoneNumber);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'No email address added!',
      );
    }
  }

  Future<void> handleEmail(String? emailAddress) async {
    if (emailAddress != null && emailAddress.isNotEmpty) {
      Uri uri = Uri(scheme: 'mailto', path: emailAddress);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      } else {
        return showScaffoldToast(
          context: Get.context!,
          message: 'No email app found to open this address.',
        );
      }
    } else {
      return showScaffoldToast(
        context: Get.context!,
        message: 'No email address added!',
      );
    }
  }

  Future<String?> deleteParty(int? partyID, {Widget? loadingWidget}) async {
    return await Get.showOverlay(
      asyncFunction: () async {
        if (partyID == null) return 'Invalid party';

        Map<String, dynamic>? _result = await partiesRepo.deleteParty(partyID);

        if (_result == null) return 'Something went wrong, please try again';

        int _statusCode = _result['statusCode'];
        if (_statusCode != 204) {
          return _result['message']?['message']?['message']?.toString();
        }
        return null;
      },
      loadingWidget: loadingWidget,
    );
  }

  @override
  void onInit() async {
    var _data = Get.arguments['partyId'];
    await getParty(_data).then((value) => update());

    super.onInit();
  }
}
