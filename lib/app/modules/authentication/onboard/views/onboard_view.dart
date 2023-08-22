import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../../widgets/constants.dart';
import '../controllers/onboard_controller.dart';

class OnboardView extends GetView<OnboardController> {
  const OnboardView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AcnooAppColors.kWhite,

      //Skip Button
      appBar: AppBar(
        actions: [
          Row(
            children: [
              TextButton(
                  onPressed: () => Get.offAndToNamed('/welcome'),
                  child: Text(
                    'Skip',
                    style:
                        TextStyle(fontSize: 18.sp, color: AcnooAppColors.k03),
                  ))
            ],
          )
        ],
      ),

      //Next / Use Acnoo POS Button
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Obx(() => TextButton(
            onPressed: () => controller.nextPage(),
            style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                textStyle: MaterialStateProperty.all(
                    TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold))),
            child: Text(
                controller.currentIndex != controller.onboardItems.length - 1
                    ? 'Next'
                    : 'Use Free Acnoo POS'))),
      ),
      body: SafeArea(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //Onboard Items
          RSizedBox(
            height: 490,
            child: PageView.builder(
              controller: controller.pageController,
              physics: const BouncingScrollPhysics(),
              onPageChanged: (value) => controller.currentIndex.value = value,
              itemCount: controller.onboardItems.length,
              itemBuilder: (context, index) => Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 44.w),
                    child: Container(
                      height: 288.h,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            controller.onboardItems[index].image,
                          ),
                        ),
                      ),
                    ),
                  ),
                  RSizedBox(height: 70),
                  Padding(
                    padding: REdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        Text(controller.onboardItems[index].title,
                            style: TextStyle(
                                color: AcnooAppColors.k02,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.bold)),
                        RSizedBox(height: 13.sp),
                        Text(
                          controller.onboardItems[index].subtitle,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 16.sp, color: AcnooAppColors.k03),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          RSizedBox(height: 80),
          //Indicator
          Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                    controller.onboardItems.length,
                    (index) => Padding(
                          padding: REdgeInsets.only(right: 8),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: controller.currentIndex.value == index
                                ? 20.w
                                : 6.w,
                            height: 6.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3.r),
                              border:
                                  Border.all(color: AcnooAppColors.kPrimary),
                              color: controller.currentIndex.value == index
                                  ? AcnooAppColors.kPrimary
                                  : Colors.transparent,
                            ),
                          ),
                        )),
              ))
        ],
      )),
    );
  }
}
