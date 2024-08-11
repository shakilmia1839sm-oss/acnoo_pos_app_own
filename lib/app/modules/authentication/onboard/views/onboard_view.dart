import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../widgets/constants.dart';
import '../controllers/onboard_controller.dart';

class OnboardView extends StatelessWidget {
  const OnboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardController>(
      init: OnboardController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;

          return Scaffold(
            body: SizedBox.fromSize(
              size: _size,
              child: SafeArea(
                maintainBottomViewPadding: true,
                child: Stack(
                  children: [
                    Positioned.fill(
                      bottom: 75.h,
                      child: PageView.builder(
                        controller: controller.onboardController,
                        itemCount: controller.onboardItems.length,
                        itemBuilder: (context, index) {
                          final _obItem = controller.onboardItems[index];
                          return Column(
                            // mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AspectRatio(
                                aspectRatio: 1,
                                child: Container(
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(_obItem.image),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: REdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 35,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _obItem.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineSmall
                                          ?.copyWith(
                                            color: AcnooAppColors.kWhite,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                    Text(
                                      _obItem.subtitle,
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            color: AcnooAppColors.kWhite,
                                          ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          );
                        },
                        onPageChanged: (value) => controller.currentPage(value),
                      ),
                    ),

                    // Scroll Indicator
                    Positioned(
                      bottom: (300).h,
                      left: 0,
                      right: 0,
                      child: ObxValue(
                        (currentIndex) => Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            controller.onboardItems.length,
                            (index) => GestureDetector(
                              onTap: () => controller.handleIndicatorTap(index),
                              child: AnimatedContainer(
                                height: 6.h,
                                width: (currentIndex.value == index
                                        ? (44 * 1.85)
                                        : 44)
                                    .w,
                                margin: REdgeInsets.only(right: 8),
                                duration: Duration(milliseconds: 200),
                                decoration: BoxDecoration(
                                  color: AcnooAppColors.kWhite.withOpacity(
                                    currentIndex.value == index ? 1 : 0.47,
                                  ),
                                  borderRadius: BorderRadius.circular(44),
                                ),
                              ),
                            ),
                          ),
                        ).marginOnly(bottom: (_size.height * 0.030).h),
                        controller.currentPage,
                      ),
                    ),

                    // Action Buttons
                    Positioned(
                      bottom: 24.h,
                      right: 0,
                      left: 0,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ObxValue(
                            (currentIndex) {
                              bool lastPage = currentIndex.value ==
                                  controller.onboardItems.length - 1;
                              return TextButton(
                                onPressed: controller.handleNext,
                                style: AcnooButtonStyle.kPrimaryTextButton
                                    .copyWith(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color?>(
                                    AcnooAppColors.kWhite,
                                  ),
                                  foregroundColor:
                                      MaterialStateProperty.all<Color?>(
                                    AcnooAppColors.k02,
                                  ),
                                ),
                                child: Text.rich(
                                  TextSpan(
                                    text: lastPage ? LangKeys.getStarted.tr : LangKeys.next.tr,
                                    children: [
                                      WidgetSpan(
                                        child: Icon(
                                          FeatherIcons.arrowRight,
                                          size: 20.sp,
                                        ),
                                      )
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              );
                            },
                            controller.currentPage,
                          ),
                          const RSizedBox(height: 24),
                          Text.rich(
                            TextSpan(
                              text: LangKeys.skip.tr,
                              recognizer: TapGestureRecognizer()
                                ..onTap = controller.handleSkip,
                            ),
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      color: AcnooAppColors.kWhite,
                                    ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
