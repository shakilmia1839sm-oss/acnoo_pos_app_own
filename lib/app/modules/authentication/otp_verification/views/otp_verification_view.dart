import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import '../controllers/otp_verification_controller.dart';

class OtpVerificationView extends GetView<OtpVerificationController> {
  const OtpVerificationView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(title: Text('Verification')),
      body: AcnooScaffoldContainer(
        child: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            padding: REdgeInsets.fromLTRB(24, 20, 24, 12),
            child: Column(
              children: [
                Text.rich(
                  TextSpan(
                    text: '6-digits pin has been sent to your email address, ',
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
                Pinput(
                  length: 6,
                  cursor: Container(
                    margin: REdgeInsets.symmetric(horizontal: 21, vertical: 16),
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
                      return 'OTP cannot be empty';
                    } else if (value.length < 6) {
                      return 'Please enter all digits';
                    }
                    return null;
                  },
                ),
                RSizedBox.vertical(30),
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
                              text: 'Didn’t receive code? ',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 16.spMax,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Resend Code',
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () async {
                                      controller.remainingSeconds.value = 120;
                                      controller.timer.cancel();
                                      controller.updateRemainingTime();
                                    },
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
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
                TextButton(
                  onPressed: () => controller.handleVerify(),
                  style: AcnooButtonStyle.kPrimaryTextButton,
                  child: Text('Verify'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
