import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class OnlineStoreController extends GetxController {
  final GetStorage box = GetStorage();

  //For Demo Store
  RxBool hasStore = RxBool(false);

  @override
  void onInit() async {
    super.onInit();
    hasStore.value = await box.read('hasStore') ?? false;
    print(hasStore);
  }
}
