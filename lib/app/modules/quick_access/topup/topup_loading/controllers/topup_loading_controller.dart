import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class TopupLoadingController extends GetxController
    with GetSingleTickerProviderStateMixin {
  RxDouble bottomPosition = RxDouble(ScreenUtil().screenHeight / 2.5);

  final MapEntry<String, String> operator = Get.arguments['operator'];
  final int rechargeAmount = Get.arguments['rechargeAmount'];
  final String topUpType = Get.arguments['topUpType'];
  final double newTopUpBalance = Get.arguments['newTopUpBalance'];

  late Animation<double> animation;
  late AnimationController animationController;
  double startValue = 2.5;
  double endValue = 4.2;

  Future<void> animateLogo() async {
    animationController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );

    final Animation<double> curvedAnimation = CurvedAnimation(
      parent: animationController,
      curve: Curves.easeInOut,
    );

    animation =
        Tween(begin: startValue, end: endValue).animate(curvedAnimation);

    animationController.addListener(() {
      bottomPosition.value = ScreenUtil().screenHeight / animation.value;
    });
    animationController.repeat(reverse: true);
  }

  @override
  void onInit() async {
    super.onInit();
    animateLogo();

    await Future.delayed(
      Duration(milliseconds: 3000),
      () => Get.offAllNamed('/topup-status', arguments: {
        "operator": operator,
        "rechargeAmount": rechargeAmount,
        "topUpType": topUpType,
        "newTopUpBalance": newTopUpBalance,
      }),
    );
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}
