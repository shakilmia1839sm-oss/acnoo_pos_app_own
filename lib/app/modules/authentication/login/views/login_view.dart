import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/login_controller.dart';

class LoginView extends StatelessWidget {
  const LoginView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      builder: (controller) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          extendBody: true,
          resizeToAvoidBottomInset: false,
          appBar: AppBar(title: Text(LangKeys.login.tr)),
          body: AcnooScaffoldContainer(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Obx(
                () => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  padding: REdgeInsets.fromLTRB(
                      20, controller.logoSize.spacing.value, 20, 0),
                  child: Form(
                    key: controller.loginFormKey,
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          height: controller.logoSize.logoHeight.value,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/acnoo_assets/splash_logo.png'),
                            ),
                          ),
                        ),
                        RSizedBox(
                            height: controller.logoSize.spacing.value * 0.5),

                        //Email Field
                        TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          controller: controller.emailController,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) => controller
                              .formController.validator
                              .validateEmail(value),
                          decoration: InputDecoration(
                              labelText: LangKeys.email.tr, hintText: 'user@example.com'),
                        ),
                        RSizedBox(height: 20),

                        //Password Field
                        TextFormField(
                          obscureText:
                              controller.formController.obscureText.value,
                          keyboardType: TextInputType.text,
                          enableSuggestions: false,
                          controller: controller.passwordController,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) => controller
                              .formController.validator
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
                                      : UniconsLine.eye),
                            ),
                          ),
                        ),
                        RSizedBox(height: 16),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                RSizedBox(
                                  height: 16,
                                  width: 16,
                                  child: Checkbox(
                                    value: controller.savePassword.value,
                                    onChanged: (value) {
                                      controller.savePassword(value);
                                    },
                                  ),
                                ),
                                RSizedBox.horizontal(12),
                                Text(
                                  '${LangKeys.savePassword.tr}?',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 12.spMax,
                                    color: AcnooAppColors.kParagraphColor,
                                  ),
                                )
                              ],
                            ),
                            //Forgot Password
                            InkResponse(
                              onTap: () => Get.toNamed('/forgot-password'),
                              child: Text(
                                '${LangKeys.forgotPassword.tr}?',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.sp, color: Color(0xff757575)),
                              ),
                            ),
                          ],
                        ),
                        RSizedBox(height: 24),
                        //Login Btn
                        TextButton(
                          onPressed: () {
                            if (controller.loginFormKey.currentState!
                                .validate()) {
                              FocusScope.of(context).unfocus();
                              controller.loginSubmit(
                                loadingWidget: AcnooLoadingWidget(),
                              );
                            }
                          },
                          style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                              textStyle: MaterialStateProperty.all(
                                  AcnooTextStyle.kHeadingText.copyWith(
                                      fontSize: 20.sp,
                                      color: AcnooAppColors.k02))),
                          child: Text(LangKeys.login.tr),
                        ),
                        RSizedBox(height: 24),

                        //Register Btn
                        Text.rich(
                          TextSpan(
                            text: '${LangKeys.haveNotAnyAccount.tr}? ',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 14.spMax,
                            ),
                            children: [
                              TextSpan(
                                  text: LangKeys.register.tr,
                                  recognizer: TapGestureRecognizer()
                                    ..onTap =
                                        () => Get.offAndToNamed('/register'),
                                  style: AcnooTextStyle.kHeadingText.copyWith(
                                      fontSize: 14.sp,
                                      color: AcnooAppColors.kPrimary))
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
