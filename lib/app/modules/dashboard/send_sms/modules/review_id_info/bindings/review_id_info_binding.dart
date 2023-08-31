import 'package:get/get.dart';

import '../controllers/review_id_info_controller.dart';

class ReviewIdInfoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReviewIdInfoController>(
      () => ReviewIdInfoController(),
    );
  }
}
