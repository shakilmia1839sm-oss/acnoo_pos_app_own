import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class TopupController extends GetxController {
  final GetStorage box = GetStorage();

  RxBool? isVerified;

  Future<void> _readData() async {
    isVerified = await (box.read('isVerified') ?? false).obs;
  }

  @override
  void onInit() async {
    super.onInit();
    _readData().then((value) => print(isVerified));
  }
}
