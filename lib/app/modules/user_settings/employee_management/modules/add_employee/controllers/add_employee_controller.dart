import 'package:get/get.dart';

import '../../../controllers/employee_management_controller.dart';

class AddEmployeeController extends GetxController {
  late RxList<String> designationList;

  late bool isEditMode;

  @override
  void onInit() {
    super.onInit();
    isEditMode = Get.arguments['isEditMode'] ?? false;
    designationList = Get.find<EmployeeManagementController>().designationList;
  }
}
