import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';

class OtpVerificationController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  RxString userEmail = RxString('');
  RxInt remainingSeconds = RxInt(30);
  late Timer timer;

  void updateRemainingTime() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        timer.cancel();
      }
    });
  }

  void handleVerify() {
    if (formKey.currentState!.validate()) {
      Get.offAllNamed('/profile-setup');
    }
  }

  @override
  void onInit() {
    userEmail.value = Get.arguments['userEmail'];
    updateRemainingTime();
    super.onInit();
  }

  @override
  void onClose() {
    timer.cancel();
    super.onClose();
  }
}
