import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class TopupController extends GetxController {
  final GetStorage box = GetStorage();

  RxBool isIDVerified = RxBool(false);

  @override
  void onInit() async {
    super.onInit();
    isIDVerified.value = await box.read('isIDVerified') ?? false;
  }
}
