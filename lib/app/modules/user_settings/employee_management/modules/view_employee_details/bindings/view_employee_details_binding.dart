import 'package:get/get.dart';

import '../controllers/view_employee_details_controller.dart';

class ViewEmployeeDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ViewEmployeeDetailsController>(
      () => ViewEmployeeDetailsController(),
    );
  }
}
