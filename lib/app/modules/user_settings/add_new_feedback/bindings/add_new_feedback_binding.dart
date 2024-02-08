import 'package:get/get.dart';

import '../controllers/add_new_feedback_controller.dart';

class AddNewFeedbackBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddNewFeedbackController>(
      () => AddNewFeedbackController(),
    );
  }
}
