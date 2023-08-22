import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../../widgets/constants.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: AcnooAppColors.kPrimary,
      body: AnimatedBuilder(
        animation: controller.animation,
        builder: (context, child) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Transform.scale(
              scale: controller.animation.value,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 500.h,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(
                                'assets/images/acnoo_assets/splash_bg.png'))),
                  ),
                  Container(
                    height: 232.h,
                    width: 232.h,
                    padding: REdgeInsets.fromLTRB(27, 43, 26, 65),
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: AcnooAppColors.kWhite),
                    child: Container(
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/acnoo_assets/splash_logo.png'))),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: REdgeInsets.only(bottom: 60, top: 0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Acnoo Pos Inventory Mobile App',
                textAlign: TextAlign.center,
                style:
                    TextStyle(fontSize: 20.sp, color: AcnooAppColors.kWhite)),
            RSizedBox(height: 8),
            Text('Version 1.0.0',
                textAlign: TextAlign.center,
                style:
                    TextStyle(fontSize: 16.sp, color: AcnooAppColors.kWhite)),
          ],
        ),
      ),
    );
  }
}
