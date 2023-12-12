import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../controllers/forgot_password_controller.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ForgotPasswordController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('Forgot Password'),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.all(20),
            child: Form(
              key: controller.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Forgot Password',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 24.spMax,
                    ),
                  ),
                  RSizedBox.vertical(8),
                  Text(
                    'Enter your email address and we will\nsend you code',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      color: AcnooAppColors.kParagraphColor,
                    ),
                  ),
                  RSizedBox.vertical(24),
                  TextFormField(
                    controller: controller.emailEditingController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      hintText: 'Enter email address',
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
                  RSizedBox.vertical(24),
                  TextButton(
                    onPressed: () {
                      // FocusScope.of(context).unfocus();
                      // controller.handleEmailSubmit(
                      //   context: context,
                      //   loadingWidget: Center(
                      //     child: LoadingAnimationWidget.inkDrop(
                      //       color: AcnooAppColors.kPrimary,
                      //       size: 50,
                      //     ),
                      //   ),
                      //   statusDialog: _OtpConfirmDialog(
                      //     userEmail: controller.emailEditingController.text,
                      //     onPress: () => Get.offNamed(
                      //       '/otp-verification',
                      //       arguments: {
                      //         "userEmail":
                      //             controller.emailEditingController.text,
                      //         "resetPassword": true
                      //       },
                      //     ),
                      //   ),
                      // );
                    },
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text('Continue'),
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
