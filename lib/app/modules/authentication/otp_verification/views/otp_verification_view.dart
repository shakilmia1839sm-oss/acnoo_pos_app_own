import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/otp_verification_controller.dart';

class OtpVerificationView extends StatelessWidget {
  const OtpVerificationView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<OtpVerificationController>(
      builder: (controller) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(title: Text(LangKeys.verification.tr)),
          body: AcnooScaffoldContainer(
            child: Form(
              key: controller.formKey,
              child: SingleChildScrollView(
                padding: REdgeInsets.fromLTRB(20, 20, 20, 12),
                child: Column(
                  children: [
                    //Info
                    Text.rich(
                      TextSpan(
                        text:
                            LangKeys.sixDigitPinHasBeenSentToYourEmailAddress.tr,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                        children: [
                          TextSpan(
                            text: controller.userEmail.value,
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.spMax,
                              fontWeight: FontWeight.w500,
                              color: AcnooAppColors.k02,
                            ),
                          ),
                        ],
                      ),
                    ),
                    RSizedBox.vertical(30),

                    //OTP Field
                    Pinput(
                      controller: controller.otpController,
                      length: 6,
                      cursor: Container(
                        margin:
                            REdgeInsets.symmetric(horizontal: 21, vertical: 16),
                        width: 3.w,
                        color: AcnooAppColors.kPrimary,
                      ),
                      focusedPinTheme: PinTheme(
                        height: 56.h,
                        width: 48.w,
                        textStyle: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 18.spMax,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: AcnooAppColors.kPrimary),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      defaultPinTheme: PinTheme(
                        height: 56.h,
                        width: 48.w,
                        textStyle: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 18.spMax,
                          fontWeight: FontWeight.w600,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: AcnooAppColors.kLine),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                      forceErrorState: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return LangKeys.otpCannotBeEmpty.tr;
                        } else if (value.length < 6) {
                          return LangKeys.pleaseEnterAllDigit.tr;
                        }
                        return null;
                      },
                    ),
                    RSizedBox.vertical(30),

                    //Resend Timer
                    Center(
                      child: Obx(() {
                        int minutes = controller.remainingSeconds.value ~/ 60;
                        int seconds = controller.remainingSeconds.value % 60;

                        String formattedTime =
                            '0$minutes:${seconds.toString().padLeft(2, '0')}';

                        return Column(
                          children: [
                            Text(
                              formattedTime,
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.spMax,
                                color: AcnooAppColors.kParagraphColor,
                              ),
                            ),
                            RSizedBox.vertical(4),
                            Visibility(
                              visible: controller.remainingSeconds.value <= 0,
                              child: Text.rich(
                                TextSpan(
                                  text: '${LangKeys.didNotReceiveCode.tr}? ',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 16.spMax,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: LangKeys.resendCode.tr,
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () async {
                                          controller.remainingSeconds(150);

                                          controller.timer.cancel();
                                          await controller.userAuthProvider
                                              .resendVerificationCode(
                                            userEmail:
                                                controller.userEmail.value,
                                          );
                                          controller.updateRemainingTime();
                                        },
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 16.spMax,
                                        fontWeight: FontWeight.w500,
                                        color: AcnooAppColors.kPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      }),
                    ),
                    RSizedBox.vertical(30),

                    //Submit Button
                    TextButton(
                      onPressed: () {
                        if (controller.formKey.currentState!.validate()) {
                          controller.handleVerify(
                            popupWidget: _OtpConfirmDialog(
                              onPress: () {
                                Get.offAllNamed('/welcome');
                              },
                            ),
                            loadingWidget: AcnooLoadingWidget(),
                          );
                        }
                      },
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text(LangKeys.verify.tr),
                    ),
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

class _OtpConfirmDialog extends StatelessWidget {
  const _OtpConfirmDialog({Key? key, this.onPress}) : super(key: key);

  final VoidCallback? onPress;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: REdgeInsets.all(24),
      child: Padding(
        padding: REdgeInsets.fromLTRB(42, 38, 42, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              LangKeys.verificationSuccessful.tr,
              style: AcnooTextStyle.kSubtitleText.copyWith(
                color: AcnooAppColors.k02,
                fontSize: 20.spMax,
                fontWeight: FontWeight.w600,
              ),
            ),
            RSizedBox(height: 16),
            Text(
              LangKeys.yourAccountWasCreatedSuccessful.tr,
              textAlign: TextAlign.center,
              style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
            ),
            RSizedBox(height: 12),
            Text(
              LangKeys.pleaseLoginToYourAccount.tr,
              textAlign: TextAlign.center,
              style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
            ),
            RSizedBox(height: 17),
            TextButton(
              onPressed: onPress,
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text(LangKeys.login.tr),
            )
          ],
        ),
      ),
    );
  }
}
