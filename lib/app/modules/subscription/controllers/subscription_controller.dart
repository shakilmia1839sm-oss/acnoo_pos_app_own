import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../data/subscription_data.dart';

class SubscriptionController extends GetxController {
  RxList<AcnooSubscriptionFeaturesModel> featureInfo =
      AcnooSubscriptionFeatures.features.obs;

  RxList<AcnooSubscriptionModel> subscriptions =
      AcnooSubscriptionFeatures.subscription.obs;

  final bool fromSettings = Get.arguments;
//----------Show Dialog----------//
  void viewDetails({required int index, required Widget popupWidget}) =>
      Get.dialog(
        popupWidget,
        transitionDuration: Duration(milliseconds: 200),
        transitionCurve: Curves.easeInOut,
        arguments: featureInfo[index],
      );
}
