import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../widgets/constants.dart';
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
            body: SizedBox.fromSize(
              size: _size,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: PageView.builder(
                      controller: controller.onboardController,
                      itemCount: controller.onboardItems.length,
                      itemBuilder: (context, index) {
                        final obContent = controller.onboardItems[index];

                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Image
                            AspectRatio(
                              aspectRatio: 383 / 369,
                              child: Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                      obContent.image,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Gap(_size.height * 0.106),

                            // Text
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Text(
                                    obContent.title,
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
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
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 16,
                                      color: AcnooAppColors.kWhite,
                                    ),
                                  ),
                                )
                              ],
                            )
                          ],
                        ).marginSymmetric(horizontal: 20);
                      },
                      onPageChanged: (value) => controller.currentPage(value),
                    ),
                  ),

                  // Indicator
                  Positioned(
                    bottom: (_size.height * 0.106) + (_size.height * 0.044),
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
                              height: 4,
                              width:
                                  currentIndex.value == index ? 44 * 1.85 : 44,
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
                        ),
                      ).marginOnly(bottom: _size.height * 0.030),
                      controller.currentPage,
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: ObxValue(
              (currentIndex) {
                bool lastPage =
                    currentIndex.value == controller.onboardItems.length - 1;
                return Column(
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
                        TextSpan(
                          text: lastPage ? 'Get Started' : 'Next ',
                          children: [
                            WidgetSpan(
                              child: Icon(
                                FeatherIcons.arrowRight,
                                size: 20,
                              ),
                            )
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ).marginOnly(bottom: _size.height * 0.024),
                    Text.rich(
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
                    ),
                  ],
                ).marginSymmetric(horizontal: 20, vertical: 20);
              },
              controller.currentPage,
            ),
          );
        },
      ),
    );
  }
}
