import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ReviewIdInfoController extends GetxController {
  final GetStorage box = GetStorage();

  Future<void> saveIDSettings() async => await box.write('isIDVerified', true);
}
