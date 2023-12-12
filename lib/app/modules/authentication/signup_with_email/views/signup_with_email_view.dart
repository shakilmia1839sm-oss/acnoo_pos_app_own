import 'package:electronics_pos/app/widgets/helper_widgets/loading_widget.dart';
import 'package:electronics_pos/app/widgets/helper_widgets/otp_verification_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/signup_with_email_controller.dart';

class SignupWithEmailView extends StatelessWidget {
  const SignupWithEmailView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetX<SignupWithEmailController>(
      init: SignupWithEmailController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Sign Up With Email'),
          ),
          body: AcnooScaffoldContainer(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    // Email Field
                    TextFormField(
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: 'Email',
                        hintText: 'Enter email',
                      ),
                      validator: (value) => controller.formController.validator
                          .validateEmail(value),
                    ),
                    const Gap(24),

                    // Password Field
                    TextFormField(
                      obscureText: controller.formController.obscureText.value,
                      keyboardType: TextInputType.visiblePassword,
                      enableSuggestions: false,
                      controller: controller.passwordController,
                      validator: (value) => controller.formController.validator
                          .validatePassword(value),
                      decoration: InputDecoration(
                        labelText: 'Password',
                        hintText: '••••••••',
                        suffixIcon: IconButton(
                          onPressed: () => controller.formController
                              .toggleObscure(
                                  controller.formController.obscureText),
                          icon: Icon(
                            controller.formController.obscureText.value
                                ? UniconsLine.eye_slash
                                : UniconsLine.eye,
                          ),
                        ),
                      ),
                    ),
                    const Gap(24),

                    // Terms & Condition Agreement
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ObxValue(
                          (isChecked) => SizedBox(
                            height: 24,
                            width: 24,
                            child: Checkbox(
                              value: isChecked.value,
                              onChanged: (value) {
                                isChecked(value);
                              },
                              visualDensity: VisualDensity(
                                horizontal: -4,
                                vertical: -4,
                              ),
                            ),
                          ),
                          controller.isTCAccepted,
                        ),
                        const Gap(8),
                        Flexible(
                          child: Text.rich(
                            TextSpan(
                              text: 'I agree to aPOS ',
                              children: [
                                TextSpan(
                                  text: 'Terms of Service ',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    color: AcnooAppColors.kPrimary,
                                  ),
                                ),
                                TextSpan(
                                  text: 'and have read and acknowledged ',
                                ),
                                TextSpan(
                                  text: 'Privacy Policy',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    color: AcnooAppColors.kPrimary,
                                  ),
                                ),
                              ],
                            ),
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Gap(24),

                    TextButton(
                      onPressed: () {
                        if (controller.formKey.currentState!.validate()) {
                          if (controller.isTCAccepted.value) {
                            FocusScope.of(context).unfocus();
                            controller.regSubmit(
                              verificationWidget: AcnooOTPVerificationDialog(
                                userIdentifier: controller.emailController.text,
                                onResend: () async => await controller
                                    .userAuthProvider
                                    .resendVerificationCode(
                                  userEmail: controller.emailController.text,
                                ),
                                onVerify: (otpCode) async =>
                                    controller.handleVerify(
                                  popupWidget: SizedBox(),
                                  loadingWidget: AcnooLoadingWidget(),
                                  otpCode: otpCode,
                                ),
                              ),
                              loadingWidget: AcnooLoadingWidget(),
                            );
                          } else {
                            showScaffoldToast(
                              context: context,
                              message:
                                  'Please check terms and conditions and try again.',
                            );
                          }
                        }
                      },
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text('Continue'),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
