import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/owner_login_controller.dart';

class OwnerLoginView extends StatelessWidget {
  const OwnerLoginView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetX<OwnerLoginController>(
      init: OwnerLoginController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(LangKeys.login.tr),
          ),
          body: AcnooScaffoldContainer(
            child: SingleChildScrollView(
              padding: REdgeInsets.symmetric(
                horizontal: _screenXPadding,
                vertical: _screenYPadding,
              ),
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
                        labelText: LangKeys.email.tr,
                        hintText: LangKeys.enterEmail.tr,
                      ),
                    ),
                    const RSizedBox(height: 20),

                    //Password Field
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
                    const RSizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Remember Me
                        Text.rich(
                          TextSpan(
                            children: [
                              // Remember Me CheckBox
                              WidgetSpan(
                                child: RSizedBox(
                                  height: 22,
                                  width: 16,
                                  child: Checkbox(
                                    value: controller.savePassword.value,
                                    onChanged: controller.savePassword,
                                    visualDensity: const VisualDensity(
                                      horizontal: -4,
                                      vertical: -2,
                                    ),
                                  ),
                                ),
                              ),
                              TextSpan(
                                text: '  ${LangKeys.rememberMe.tr}',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 16.sp,
                                  color: AcnooAppColors.kParagraphColor,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => controller.savePassword(
                                        !controller.savePassword.value,
                                      ),
                              )
                            ],
                          ),
                        ),

                        // Forgot Password
                        Text.rich(
                          TextSpan(
                            text: '${LangKeys.forgotPassword.tr}?',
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
                    const RSizedBox(height: 24),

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
                      child: Text(LangKeys.login.tr),
                    ),
                    const RSizedBox(height: 16),

                    // SignUp Redirect Button
                    Text.rich(
                      TextSpan(
                        text: '${LangKeys.doNtHaveAnAccount.tr}? ',
                        children: [
                          TextSpan(
                            text: LangKeys.signUp.tr,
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
