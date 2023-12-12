import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/helper_widgets/loading_widget.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/constants.dart';
import '../controllers/owner_login_controller.dart';

class OwnerLoginView extends StatelessWidget {
  const OwnerLoginView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetX<OwnerLoginController>(
      init: OwnerLoginController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Log In'),
          ),
          body: AcnooScaffoldContainer(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Form(
                key: controller.loginFormKey,
                child: Column(
                  children: [
                    //Email Field
                    TextFormField(
                      keyboardType: TextInputType.emailAddress,
                      controller: controller.emailController,
                      validator: (value) => controller.formController.validator
                          .validateEmail(value),
                      decoration: InputDecoration(
                        labelText: 'Email / Phone Number',
                        hintText: 'Enter email/phone number',
                      ),
                    ),
                    const Gap(20),

                    //Password Field
                    TextFormField(
                      obscureText: controller.formController.obscureText.value,
                      keyboardType: TextInputType.text,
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
                    const Gap(12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Remember Me
                        Text.rich(
                          TextSpan(
                            children: [
                              // Remember Me CheckBox
                              WidgetSpan(
                                child: SizedBox(
                                  height: 22,
                                  width: 16,
                                  child: Checkbox(
                                    value: controller.savePassword.value,
                                    onChanged: controller.savePassword,
                                    visualDensity: VisualDensity(
                                      horizontal: -4,
                                      vertical: -2,
                                    ),
                                  ),
                                ),
                              ),
                              TextSpan(
                                text: '  Remember me',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.sp,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => controller.savePassword(
                                      !controller.savePassword.value),
                              )
                            ],
                          ),
                        ),

                        // Forgot Password
                        Text.rich(
                          TextSpan(
                            text: 'Forgot Password?',
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => Get.toNamed('/forgot-password'),
                          ),
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.sp,
                            color: AcnooAppColors.kPrimary,
                          ),
                        )
                      ],
                    ),
                    const Gap(24),

                    // Login Button
                    TextButton(
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        if (controller.loginFormKey.currentState!.validate()) {
                          controller.loginSubmit(
                            loadingWidget: AcnooLoadingWidget(),
                          );
                        }
                      },
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text('Login'),
                    ),
                    const Gap(16),

                    // SignUp Redirect Button
                    Text.rich(
                      TextSpan(
                        text: 'Don’t have an account? ',
                        children: [
                          TextSpan(
                            text: 'Sign Up',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax,
                              fontWeight: FontWeight.w600,
                              color: AcnooAppColors.kPrimary,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () => Get.back(closeOverlays: true),
                          ),
                        ],
                      ),
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        color: AcnooAppColors.kParagraphColor,
                      ),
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
