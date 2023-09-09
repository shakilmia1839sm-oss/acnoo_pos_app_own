import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../controllers/topup_loading_controller.dart';

class TopupLoadingView extends GetView<TopupLoadingController> {
  const TopupLoadingView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: ScreenUtil().screenHeight,
        width: ScreenUtil().screenWidth,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/acnoo_assets/topup_loading.png'),
          ),
        ),
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: controller.animationController,
              builder: (context, child) => Obx(
                () => Positioned(
                  bottom: controller.bottomPosition.value,
                  right: 0,
                  left: 0,
                  height: 212.h,
                  child: Container(
                    height: 212.h,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                            'assets/images/acnoo_assets/logo_lg.png'),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: 350.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                        'assets/images/acnoo_assets/topup_loading_hand.png'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
