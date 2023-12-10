import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../shared_controller/form_validation_controller.dart';

class SignupWithPhoneController extends GetxController {
  //-------------Other Dependency--------------//
  final formController = Get.put<AcnooFormController>(AcnooFormController());
  //-------------Other Dependency--------------//

  //-------------Form Field Props--------------//
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController phoneNumberController =
      TextEditingController();
  late final TextEditingController passwordController = TextEditingController();

  RxBool isTCAccepted = RxBool(false);
  //-------------Form Field Props--------------//
}
