import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../widgets/constants.dart';
import '../controllers/splash_controller.dart';

class SplashNewView extends StatelessWidget {
  const SplashNewView({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialized here for instant auto dispose
    Get.put<SplashController>(SplashController());
    return GetBuilder<SplashController>(
      init: SplashController(),
      builder: (controller) {
        return LayoutBuilder(builder: (context, constraints) {
          var windowSize = Size(constraints.maxWidth, constraints.maxHeight);
          return Container(
            height: windowSize.height,
            width: windowSize.width,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'assets/images/acnoo_assets/splash_bg_2.png',
                ),
                fit: BoxFit.fitWidth,
              ),
            ),
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: Column(
                children: [
                  // aPos Logo
                  Container(
                    height: windowSize.height * 0.038,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(
                          'assets/images/acnoo_assets/apos_splash_logo.png',
                        ),
                      ),
                    ),
                  ),
                  const Gap(24),

                  // aPos Tagline
                  Text(
                    'Manage Your Business\nBy Mobile App',
                    textAlign: TextAlign.center,
                    style: AcnooTextStyle.kHeadingText.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AcnooAppColors.kWhite,
                    ),
                  ).marginSymmetric(horizontal: 24),

                  // Copyright and Version
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Copyright: Acnoo',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w400,
                            color: AcnooAppColors.kWhite,
                          ),
                        ),
                        const Gap(8),
                        Text(
                          'Version 1.0.0  ',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w400,
                            color: AcnooAppColors.kWhite,
                          ),
                        ),
                      ],
                    ).marginOnly(bottom: 30),
                  )
                ],
              ).marginOnly(top: windowSize.height * 0.06),
            ),
          );
        });
      },
    );
  }
}
