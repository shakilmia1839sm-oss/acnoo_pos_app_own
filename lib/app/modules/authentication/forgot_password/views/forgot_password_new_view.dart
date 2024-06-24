import 'package:electronics_pos/app/widgets/helper_widgets/otp_verification_dialog.dart';
import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/forgot_password_controller.dart';

class ForgotPasswordNewView extends StatelessWidget {
  const ForgotPasswordNewView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ForgotPasswordController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title:  Text(LangKeys.forgotPassword.tr),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.all(20),
            child: Form(
              key: controller.formKey,
              child: Column(
                children: [
                  // Description
                  Text(
                    LangKeys.resetYourPasswordUsingEmailAddress.tr,
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      color: AcnooAppColors.kParagraphColor,
                    ),
                  ),
                  const Gap(24),

                  //Email Field
                  TextFormField(
                    controller: controller.emailEditingController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: LangKeys.email.tr,
                      hintText: LangKeys.enterEmail.tr,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your email address";
                      } else if (!value.isEmail) {
                        return "Please enter valid email address";
                      }
                      return null;
                    },
                  ),
                  const Gap(24),

                  // Action Button
                  TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        FocusScope.of(context).unfocus();

                        controller.handleEmailSubmit(
                            loadingWidget: AcnooLoadingWidget(),
                            verificationWidget: AcnooOTPVerificationDialog(
                              userIdentifier:
                                  controller.emailEditingController.text,
                              onResend: () async => await controller
                                  .userAuthProvider
                                  .resendVerificationCode(
                                userEmail:
                                    controller.emailEditingController.text,
                              ),
                              onVerify: (otpCode) async =>
                                  await controller.handleVerify(
                                popupWidget: SizedBox(),
                                loadingWidget: AcnooLoadingWidget(),
                                otpCode: otpCode,
                              ),
                            )
                            // statusDialog: _OtpConfirmDialog(
                            //   userEmail: controller.emailEditingController.text,
                            //   onPress: () => Get.offNamed(
                            //     '/otp-verification',
                            //     arguments: {
                            //       "userEmail":
                            //           controller.emailEditingController.text,
                            //       "resetPassword": true
                            //     },
                            //   ),
                            // ),
                            );
                      }
                    },
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text(LangKeys.continues.tr),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OtpConfirmDialog extends StatelessWidget {
  const _OtpConfirmDialog({
    Key? key,
    required this.userEmail,
    this.onPress,
  }) : super(key: key);

  final String userEmail;
  final VoidCallback? onPress;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: REdgeInsets.all(20),
      child: Padding(
        padding: REdgeInsets.fromLTRB(24, 38, 24, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Verify Your Email',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                color: AcnooAppColors.k02,
                fontSize: 20.spMax,
                fontWeight: FontWeight.w600,
              ),
            ),
            RSizedBox(height: 16),
            Text.rich(
              TextSpan(
                text: 'We have sent a confirmation email to ',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 16.spMax,
                ),
                children: [
                  TextSpan(
                    text: userEmail,
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 16.spMax,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  TextSpan(
                    text:
                        '\n\nIt May be that the mail ended up in your spam folder.',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 16.spMax,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            RSizedBox(height: 17),
            TextButton(
              onPressed: onPress,
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text('Verify'),
            )
          ],
        ),
      ),
    );
  }
}
