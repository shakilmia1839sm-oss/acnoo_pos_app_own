import 'package:get/get.dart';

import '../../../../../data/user_info/subscriptions/plan_history_model.dart'
    as plan;
import '../../../../../data/user_info/subscriptions/subscription_repo.dart';

class YourPackageController extends GetxController {
  final _subscriptionRepo = SubscriptionRepository.getInstance();
  plan.Data? planDetails;
  bool isLoading = true;

  @override
  void onInit() async {
    await _subscriptionRepo
        .getPlanHistory()
        .then((value) => planDetails = value?.data)
        .then((value) => isLoading = false)
        .then((value) => update());
    super.onInit();
  }
}
