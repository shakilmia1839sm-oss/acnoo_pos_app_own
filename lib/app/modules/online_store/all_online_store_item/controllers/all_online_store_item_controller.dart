import 'package:get/get.dart';

class AllOnlineStoreItemController extends GetxController {
  List<String> sortBy = [
    "All Items",
    "In Stock",
    "Out of Stock",
    "Show items not in store",
  ];
  RxString selectedSortBy = ''.obs;

  @override
  void onInit() {
    super.onInit();
    selectedSortBy.value = sortBy.first;
  }
}
