import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';

import '../controllers/onboard_controller.dart';

class OnboardView extends StatelessWidget {
  const OnboardView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardController>(
      init: OnboardController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final Size _size = constraints.biggest;
          return Scaffold(
            body: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  // Onboard Images
                  Flexible(
                    flex: 9,
                    child: PageView.builder(
                      controller: controller.imageController,
                      itemCount: controller.onboardItems.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final obContent = controller.onboardItems[index];
                        return AspectRatio(
                          aspectRatio: 383 / 369,
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  obContent.image,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      onPageChanged: (value) => controller.currentPage(value),
                    ).marginOnly(bottom: _size.height * 0.015),
                  ),

                  // Indicator
                  ObxValue(
                    (currentIndex) => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        controller.onboardItems.length,
                        (index) => AnimatedContainer(
                          height: 4,
                          width: currentIndex.value == index ? 44 * 1.85 : 44,
                          margin: const EdgeInsets.only(right: 8),
                          duration: Duration(milliseconds: 200),
                          decoration: BoxDecoration(
                            color: AcnooAppColors.kWhite.withOpacity(
                              currentIndex.value == index ? 1 : 0.47,
                            ),
                            borderRadius: BorderRadius.circular(44),
                          ),
                        ),
                      ),
                    ).marginOnly(bottom: _size.height * 0.030),
                    controller.currentPage,
                  ),

                  // Onboard Text
                  Flexible(
                    flex: 2,
                    child: PageView.builder(
                      controller: controller.textController,
                      physics: const NeverScrollableScrollPhysics(),
                      onPageChanged: (value) => controller.currentPage(value),
                      itemCount: controller.onboardItems.length,
                      itemBuilder: (context, index) {
                        final obContent = controller.onboardItems[index];
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Flexible(
                              child: Text(
                                obContent.title,
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w600,
                                  color: AcnooAppColors.kWhite,
                                ),
                              ),
                            ),
                            Gap(_size.height * 0.010),
                            Flexible(
                              child: Text(
                                obContent.subtitle,
                                textAlign: TextAlign.center,
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16,
                                  color: AcnooAppColors.kWhite,
                                ),
                              ),
                            )
                          ],
                        ).marginSymmetric(horizontal: 20);
                      },
                    ),
                  )
                ],
              ),
            ),
            bottomNavigationBar: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(
                  onPressed: () => controller.handleNext(),
                  style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                    backgroundColor: MaterialStateProperty.all<Color>(
                      AcnooAppColors.kWhite,
                    ),
                    foregroundColor: MaterialStateProperty.all<Color>(
                      AcnooAppColors.k02,
                    ),
                  ),
                  child: Text.rich(
                    TextSpan(text: 'Next'),
                  ),
                ).marginOnly(bottom: _size.height * 0.024),
                ObxValue((currentPage) {
                  bool lastPage =
                      currentPage.value == controller.onboardItems.length - 1;
                  return Text.rich(
                    TextSpan(
                      text: lastPage ? null : 'Skip',
                      recognizer: lastPage
                          ? null
                          : (TapGestureRecognizer()
                            ..onTap = () => controller.handleSkip()),
                    ),
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 18,
                      color: AcnooAppColors.kWhite,
                    ),
                  );
                }, controller.currentPage)
              ],
            ).marginSymmetric(horizontal: 20, vertical: 20),
          );
        },
      ),
    );
  }
}
