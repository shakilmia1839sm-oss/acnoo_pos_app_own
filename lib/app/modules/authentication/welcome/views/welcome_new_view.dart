import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/welcome_controller.dart';

class WelcomeNewView extends StatelessWidget {
  const WelcomeNewView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<WelcomeController>(
      init: WelcomeController(),
      builder: (controller) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(),
          body: LayoutBuilder(
            builder: (context, constraints) {
              final Size _windowSize = constraints.biggest;

              return AcnooScaffoldContainer(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      LangKeys.createFreeAccount.tr,
                      style: AcnooTextStyle.kHeadingText.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(_windowSize.height * 0.008),

                    // Subtitle
                    Text(
                      LangKeys.welcomeDescription.tr,
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                    ),
                    Gap(_windowSize.height * 0.040),

                    /*
                    // Sign Up with Mobile Button
                    OutlinedButton(
                      onPressed: () => Get.toNamed('/signup-with-phone'),
                      style: AcnooButtonStyle.kOutlineButton.copyWith(
                        alignment: Alignment.centerRight,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            IconlyBold.call,
                            color: AcnooAppColors.kPrimary,
                          ),
                          Gap(_windowSize.width * 0.008),
                          Text('Sign Up With Mobile'),
                        ],
                      ),
                    ),
                    Gap(_windowSize.height * 0.016),
                    */
                    // Sign Up with Email Button
                    OutlinedButton(
                      onPressed: () => Get.toNamed('/signup-with-email'),
                      style: AcnooButtonStyle.kOutlineButton.copyWith(
                        alignment: Alignment.center,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.email_outlined,
                            color: AcnooAppColors.k06,
                          ),
                          Gap(_windowSize.width * 0.008),
                          Text(LangKeys.signUpWithEmail.tr),
                        ],
                      ),
                    ),
                    Gap(_windowSize.height * 0.016),

                    /*
                    // Continue with Google Button
                    OutlinedButton(
                      onPressed: () {},
                      style: AcnooButtonStyle.kOutlineButton.copyWith(
                        alignment: Alignment.centerRight,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // const Gap(50),
                          Flexible(
                            child: Image.asset(
                              'assets/images/oauth_logo/google_logo.png',
                              height: 24,
                              width: 24,
                            ),
                          ),
                          Gap(_windowSize.width * 0.008),
                          Text('Continue with Google'),
                        ],
                      ),
                    ),
                    Gap(_windowSize.height * 0.016),

                    // Continue with Apple Button
                    OutlinedButton(
                      onPressed: () {},
                      style: AcnooButtonStyle.kOutlineButton.copyWith(
                        alignment: Alignment.centerRight,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Image.asset(
                              'assets/images/oauth_logo/apple_logo.png',
                              height: 24,
                              width: 24,
                            ),
                          ),
                          Gap(_windowSize.width * 0.008),
                          Text('Continue with Apple'),
                        ],
                      ),
                    ),
                    Gap(_windowSize.height * 0.016),

                    // Continue with Facebook Button
                    OutlinedButton(
                      onPressed: () {},
                      style: AcnooButtonStyle.kOutlineButton.copyWith(
                        alignment: Alignment.centerRight,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // const Gap(50),
                          Flexible(
                            child: Image.asset(
                              'assets/images/oauth_logo/facebook_logo.png',
                              height: 24,
                              width: 24,
                            ),
                          ),
                          Gap(_windowSize.width * 0.008),
                          Text('Continue with Facebook'),
                        ],
                      ),
                    ),
                    Gap(_windowSize.height * 0.030),
                    const Spacer(),
                    */

                    // Divider
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Container(
                            height: 1.5,
                            margin: EdgeInsets.only(right: 16),
                            decoration: BoxDecoration(
                              color: AcnooAppColors.kLine,
                            ),
                          ),
                        ),
                        Text(
                          LangKeys.or.tr,
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 1.5,
                            margin: EdgeInsets.only(left: 16),
                            decoration: BoxDecoration(
                              color: AcnooAppColors.kLine,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Gap(_windowSize.height * 0.016),
                    // Admin Login
                    Align(
                      child: TextButton(
                        onPressed: () => Get.toNamed('/owner-login'),
                        style: AcnooButtonStyle.kPrimaryTextButton,
                        child: Text(LangKeys.login.tr),
                      ),
                    ),
                    Gap(_windowSize.height * 0.016),
                    /*
                    // Staff Login
                    Align(
                      alignment: Alignment.center,
                      child: Text.rich(
                        TextSpan(
                          text: 'Are You Staff? Please  ',
                          children: [
                            TextSpan(
                              text: 'Login Here ',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontWeight: FontWeight.w500,
                                color: AcnooAppColors.kPrimary,
                              ),
                              children: [
                                WidgetSpan(
                                  child: Icon(
                                    FeatherIcons.arrowRight,
                                    size: 22.sp,
                                    color: AcnooAppColors.kPrimary,
                                  ),
                                )
                              ],
                              recognizer: TapGestureRecognizer()..onTap = () {},
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    )
                    */
                  ],
                ).marginAll(_windowSize.height * 0.020),
              );
            },
          ),
        );
      },
    );
  }
}
