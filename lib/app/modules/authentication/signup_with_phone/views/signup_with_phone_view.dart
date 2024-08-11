import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/signup_with_phone_controller.dart';

class SignupWithPhoneView extends StatelessWidget {
  const SignupWithPhoneView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetX<SignupWithPhoneController>(
      builder: (controller) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title:  Text(LangKeys.signUpWithMobile.tr),
          ),
          body: AcnooScaffoldContainer(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Form(
                child: Column(
                  children: [
                    // Phone Number Field
                    TextFormField(
                      controller: controller.phoneNumberController,
                      decoration: InputDecoration(
                        labelText: LangKeys.mobileNumber.tr,
                        hintText: LangKeys.enterMobileNumber.tr,
                      ),
                    ),
                    const Gap(24),

                    // Password Field
                    TextFormField(
                      obscureText: controller.formController.obscureText.value,
                      keyboardType: TextInputType.text,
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
                              text: '${LangKeys.iAgreeToAPOS.tr} ',
                              children: [
                                TextSpan(
                                  text: '${LangKeys.termOfServices.tr} ',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.spMax,
                                    color: AcnooAppColors.kPrimary,
                                  ),
                                ),
                                TextSpan(
                                  text: '${LangKeys.andHaveReadAndAcknowledge.tr} ',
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
                            // TODO: Add SignUp functionality here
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
