import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class TopupTypeController extends GetxController {
  final GetStorage box = GetStorage();

  Rx<MapEntry<String, String>?> selectedOperator =
      Rx<MapEntry<String, String>?>(null);

  List<String> topUpTypes = [
    'Prepaid',
    'Postpaid',
    'Skitto',
  ];
  RxString selectedTopUpTypes = RxString('');

  int rechargeAmount = 0;
  double topUpBalance = 0;

  @override
  void onInit() async {
    super.onInit();
    selectedOperator.value = Get.arguments['operator'];
    rechargeAmount = Get.arguments['rechargeAmount'];
    topUpBalance = await box.read('topUpBalance');
    selectedTopUpTypes.value = topUpTypes.first;
    update();
  }
}
