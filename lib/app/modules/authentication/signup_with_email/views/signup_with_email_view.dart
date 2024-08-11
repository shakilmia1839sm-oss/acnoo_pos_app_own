import 'package:electronics_pos/app/widgets/helper_widgets/loading_widget.dart';
import 'package:electronics_pos/app/widgets/helper_widgets/otp_verification_dialog.dart';
import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/signup_with_email_controller.dart';

class SignupWithEmailView extends StatelessWidget {
  const SignupWithEmailView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetX<SignupWithEmailController>(
      init: SignupWithEmailController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title:  Text(LangKeys.signUpWithEmail.tr),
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
                        labelText: LangKeys.email.tr,
                        hintText: LangKeys.enterEmail.tr,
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
                        labelText: LangKeys.password.tr,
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
                              text: LangKeys.iAgreeToAPOS.tr,
                              children: [
                                TextSpan(
                                  text: LangKeys.termOfServices.tr,
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    color: AcnooAppColors.kPrimary,
                                  ),
                                ),
                                TextSpan(
                                  text: LangKeys.andHaveReadAndAcknowledge.tr,
                                ),
                                TextSpan(
                                  text: LangKeys.privacyPolicy.tr,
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
                                  LangKeys.pleaseCheckTermAndConditionAndCheckAgain.tr,
                            );
                          }
                        }
                      },
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text(LangKeys.continues.tr),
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
