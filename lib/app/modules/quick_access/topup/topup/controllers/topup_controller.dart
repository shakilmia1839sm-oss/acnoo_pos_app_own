import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class TopupController extends GetxController {
  final GetStorage box = GetStorage();

  RxBool isIDVerified = RxBool(false);
  RxDouble topUpBalance = RxDouble(0);

  @override
  void onInit() async {
    super.onInit();

    isIDVerified.value = await box.read('isIDVerified') ?? false;
    topUpBalance.value = await box.read('topUpBalance') ?? 0;
  }
}
