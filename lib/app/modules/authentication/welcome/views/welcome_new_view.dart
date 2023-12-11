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
            body: AcnooScaffoldContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    'Create a  Account',
                    style: AcnooTextStyle.kHeadingText.copyWith(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Gap(8),
                  // Subtitle
                  Text(
                    'Sign up with your email and mobile or continue with social media',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 16.sp,
                      color: AcnooAppColors.kParagraphColor,
                    ),
                  ),
                  const Gap(40),

                  // Sign Up with Mobile Button
                  OutlinedButton(
                    onPressed: () => Get.toNamed('/signup-with-phone'),
                    style: AcnooButtonStyle.kOutlineButton.copyWith(
                      alignment: Alignment.centerRight,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // const Gap(50),
                        Icon(
                          IconlyBold.call,
                          color: AcnooAppColors.kPrimary,
                        ),
                        const Gap(8),
                        Text('Sign Up With Mobile'),
                      ],
                    ),
                  ),
                  const Gap(16),

                  // Sign Up with Email Button
                  OutlinedButton(
                    onPressed: () => Get.toNamed('/signup-with-email'),
                    style: AcnooButtonStyle.kOutlineButton.copyWith(
                      alignment: Alignment.center,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // const Gap(50),
                        Icon(
                          Icons.email_outlined,
                          color: AcnooAppColors.k06,
                        ),
                        const Gap(8),
                        Text('Sign Up With Email'),
                      ],
                    ),
                  ),
                  const Gap(16),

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
                        const Gap(8),
                        Text('Continue with Google'),
                      ],
                    ),
                  ),
                  const Gap(16),

                  // Continue with Apple Button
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
                            'assets/images/oauth_logo/apple_logo.png',
                            height: 24,
                            width: 24,
                          ),
                        ),
                        const Gap(8),
                        Text('Continue with Apple'),
                      ],
                    ),
                  ),
                  const Gap(16),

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
                        const Gap(8),
                        Text('Continue with Facebook'),
                      ],
                    ),
                  ),
                  const Gap(30),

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
                        'or',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 18.sp,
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
                  const Gap(30),

                  // Admin Login
                  TextButton(
                    onPressed: () => Get.toNamed('/owner-login'),
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text('Login'),
                  ),
                  const Gap(16),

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
                ],
              ).paddingAll(20),
            ),
          );
        });
  }
}
