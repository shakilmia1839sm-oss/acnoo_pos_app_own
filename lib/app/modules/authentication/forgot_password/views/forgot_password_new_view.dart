import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../services/language/lang_keys.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../widgets/helper_widgets/otp_verification_dialog.dart';
import '../controllers/forgot_password_controller.dart';

class ForgotPasswordNewView extends StatelessWidget {
  const ForgotPasswordNewView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;

    return GetBuilder<ForgotPasswordController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(LangKeys.forgotPassword.tr),
        ),
        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.symmetric(
              horizontal: _screenXPadding,
              vertical: _screenYPadding,
            ),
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
                  const RSizedBox(height: 24),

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
                  const RSizedBox(height: 24),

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
                              userEmail: controller.emailEditingController.text,
                            ),
                            onVerify: (otpCode) async =>
                                await controller.handleVerify(
                              popupWidget: SizedBox(),
                              loadingWidget: AcnooLoadingWidget(),
                              otpCode: otpCode,
                            ),
                          ),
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
