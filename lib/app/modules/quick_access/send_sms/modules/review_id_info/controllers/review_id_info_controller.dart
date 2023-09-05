import 'package:electronics_pos/app/modules/quick_access/send_sms/controllers/send_sms_controller.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ReviewIdInfoController extends GetxController {
  final GetStorage box = GetStorage();

  Future<void> saveIDSettings() async => box
      .write('isIDVerified', true)
      .then((value) => Get.find<SendSmsController>().onInit());
}
