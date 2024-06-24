import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/register_controller.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<RegisterController>(
      init: RegisterController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          extendBody: true,
          resizeToAvoidBottomInset: false,
          appBar: AppBar(title: Text(LangKeys.register.tr)),
          body: AcnooScaffoldContainer(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Obx(
                () => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  padding: REdgeInsets.fromLTRB(
                      20, controller.logoSize.spacing.value, 20, 16),
                  child: Form(
                    key: controller.regFormKey,
                    child: Column(
                      children: [
                        //Acnoo Logo
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          height: controller.logoSize.logoHeight.value * 0.95,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  'assets/images/acnoo_assets/splash_logo.png'),
                            ),
                          ),
                        ),
                        RSizedBox(
                          height: controller.logoSize.spacing.value * 0.5,
                        ),

                        //Email Field
                        TextFormField(
                          controller: controller.emailController,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) => controller
                              .formController.validator
                              .validateEmail(value),
                          decoration: InputDecoration(
                            labelText: LangKeys.email.tr,
                            hintText: 'user@example.com',
                          ),
                        ),
                        RSizedBox(height: 20),

                        //Password Field
                        TextFormField(
                          obscureText:
                              controller.formController.obscureText.value,
                          controller: controller.passwordController,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          keyboardType: TextInputType.visiblePassword,
                          validator: (value) => controller
                              .formController.validator
                              .validatePassword(value,
                                  isRegistrationForm: true),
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
                        RSizedBox(height: 20),

                        //Confirm Password Field
                        TextFormField(
                          obscureText:
                              controller.formController.obscureText2.value,
                          controller: controller.confirmPasswordController,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          textInputAction: TextInputAction.done,
                          keyboardType: TextInputType.visiblePassword,
                          validator: (value) => controller
                              .formController.validator
                              .validateConfirmPassword(
                                  value, controller.passwordController.text),
                          decoration: InputDecoration(
                            labelText: LangKeys.confirmPassword.tr,
                            hintText: '••••••••',
                            suffixIcon: IconButton(
                              onPressed: () => controller.formController
                                  .toggleObscure(
                                      controller.formController.obscureText2),
                              icon: Icon(
                                  controller.formController.obscureText2.value
                                      ? UniconsLine.eye_slash
                                      : UniconsLine.eye),
                            ),
                          ),
                        ),
                        RSizedBox.vertical(16),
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
                                fontSize: 14.spMax,
                                color: AcnooAppColors.kParagraphColor,
                              ),
                            )
                          ],
                        ),
                        RSizedBox(height: 24),

                        //Register Button
                        TextButton(
                          onPressed: () {
                            FocusScope.of(context).unfocus();
                            controller.regSubmit(
                              popupWidget: ConfirmMailDialog(
                                userEmail: controller.emailController.text,
                                onPress: () {
                                  if (Get.isOverlaysOpen) {
                                    Get.close(1);
                                  }
                                  Get.offAndToNamed(
                                    '/otp-verification',
                                    arguments: {
                                      'userEmail':
                                          controller.emailController.text
                                    },
                                  );
                                },
                              ),
                              loadingWidget: AcnooLoadingWidget(),
                            );
                          },
                          style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                            textStyle: MaterialStateProperty.all(
                              AcnooTextStyle.kHeadingText.copyWith(
                                  fontSize: 20.sp, color: AcnooAppColors.k02),
                            ),
                          ),
                          child: Text(LangKeys.register.tr),
                        ),
                        RSizedBox(height: 24),

                        //Login Btn
                        Text.rich(
                          TextSpan(
                            text: '${LangKeys.alreadyHaveAnAccount.tr}? ',
                            style: AcnooTextStyle.kSubtitleText
                                .copyWith(fontSize: 14.spMax),
                            children: [
                              TextSpan(
                                text: LangKeys.login.tr,
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () => Get.offAndToNamed('/login'),
                                style: AcnooTextStyle.kHeadingText.copyWith(
                                    fontSize: 14.sp,
                                    color: AcnooAppColors.kPrimary),
                              )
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

class ConfirmMailDialog extends StatelessWidget {
  const ConfirmMailDialog({
    Key? key,
    required this.userEmail,
    this.onPress,
  }) : super(key: key);
  final userEmail;
  final VoidCallback? onPress;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        insetPadding: REdgeInsets.all(24),
        child: Padding(
          padding: REdgeInsets.fromLTRB(42, 38, 42, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(LangKeys.verifyYourEmail.tr,
                  style: AcnooTextStyle.kHeadingText
                      .copyWith(color: AcnooAppColors.k02)),
              RSizedBox(height: 16),
              Text(LangKeys.weHaveAConfirmationEmailSendTo.tr,
                  textAlign: TextAlign.center,
                  style: AcnooTextStyle.kSubtitleText),
              RSizedBox(height: 4),
              Text(
                userEmail,
                textAlign: TextAlign.center,
                style: AcnooTextStyle.kHeadingText
                    .copyWith(fontSize: 16.sp, color: AcnooAppColors.k02),
              ),
              RSizedBox(height: 12),
              Text(LangKeys.itMayBeThatTheMailEndedUpInYourSpamFolder.tr,
                  textAlign: TextAlign.center,
                  style: AcnooTextStyle.kSubtitleText),
              RSizedBox(height: 17),
              TextButton(
                  onPressed: onPress,
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text(LangKeys.gotIt.tr))
            ],
          ),
        ),
      ),
    );
  }
}
