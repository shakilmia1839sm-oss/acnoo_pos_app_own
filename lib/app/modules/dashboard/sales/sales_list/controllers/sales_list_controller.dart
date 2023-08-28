import 'package:get/get.dart';

class SalesListController extends GetxController
    with GetSingleTickerProviderStateMixin {
  //Filter By Frequency
  List<String> filterFrequency = [
    'Weekly',
    'Monthly',
  ];
  RxString selectedFilterFrequency = ''.obs;

  @override
  void onInit() {
    super.onInit();
    selectedFilterFrequency.value = filterFrequency.first;
  }
}
