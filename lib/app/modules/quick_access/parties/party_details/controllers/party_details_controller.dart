import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../data/business/parties/parties_model.dart';
import '../../../../../data/business/parties/parties_repo.dart';
import '../../../../../widgets/common_widgets.dart';

class PartyDetailsController extends GetxController {
  final partiesRepo = PartiesRepoSingleton.instance;
   Party party = Party();
  // void assignParty() {
  //   var _data = Get.arguments?["party"];

  //   if (_data != null && _data is Party) {
  //     party = _data;
  //   }
  // }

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
      }
    } else {
      showScaffoldToast(
        context: Get.context!,
        message: 'No email address added!',
      );
    }
  }

  Future<void> deleteParty(int partyID) async {
    await Get.showOverlay(
      asyncFunction: () async {
        try {
          await partiesRepo.deleteParty(partyID);
          partiesRepo.partiesList.removeWhere((party) => party.id == partyID);
        } catch (e) {
          print("Error deleting brand: $e");
        }
      },
      loadingWidget: Center(
        child: CircularProgressIndicator(),
      ),
    ).then(
      (value) => update(),
    );
  }

  @override
  void onInit() async {
    party = Get.arguments?["party"] as Party;
    // assignParty();
    // await partiesRepo.getPartyDetails(11);
    super.onInit();
  }
}
