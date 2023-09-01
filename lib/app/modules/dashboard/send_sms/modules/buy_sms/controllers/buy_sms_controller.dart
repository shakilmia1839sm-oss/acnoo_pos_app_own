import 'package:electronics_pos/app/data/payment_option.dart';
import 'package:get/get.dart';

import '../data/sms_offer_data.dart';

class BuySmsController extends GetxController {
  final List<AcnooPaymentInfo> paymentOptions =
      AcnooPaymentMethods().paymentOptions;

  Rx<AcnooPaymentInfo?> selectedMethod = Rx<AcnooPaymentInfo?>(null);
  final smsOffers = AcnooSMSOffers.smsOffers;
  RxInt selectedOffer = 0.obs;

  @override
  void onInit() {
    super.onInit();
    selectedMethod.value = paymentOptions.first;
  }
}
