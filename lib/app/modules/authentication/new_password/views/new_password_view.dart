import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:unicons/unicons.dart';

import '../controllers/new_password_controller.dart';

class NewPasswordView extends StatelessWidget {
  const NewPasswordView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<NewPasswordController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('Create New Password'),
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
                    'Set Up New Password',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  RSizedBox.vertical(8),
                  Text(
                    'Reset your password to recovery and\nlog in your account',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      color: AcnooAppColors.kParagraphColor,
                    ),
                  ),
                  RSizedBox.vertical(12),

                  //Password Field
                  Obx(
                    () => TextFormField(
                      obscureText: controller.formController.obscureText.value,
                      controller: controller.passwordController,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      textInputAction: TextInputAction.next,
                      validator: (value) => controller.formController.validator
                          .validatePassword(value, isRegistrationForm: true),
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
                  ),
                  RSizedBox(height: 20),

                  //Confirm Password Field
                  Obx(
                    () => TextFormField(
                      obscureText: controller.formController.obscureText2.value,
                      controller: controller.confirmPasswordController,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      textInputAction: TextInputAction.go,
                      validator: (value) => controller.formController.validator
                          .validateConfirmPassword(
                              value, controller.passwordController.text),
                      decoration: InputDecoration(
                        labelText: 'Confirm Password',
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
                  ),

                  RSizedBox.vertical(12 * 2),

                  TextButton(
                    onPressed: () {
                      FocusScope.of(context).unfocus();
                      controller.handleChangingPassword(
                        context: context,
                        loadingWidget: Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color: AcnooAppColors.kPrimary,
                            size: 50,
                          ),
                        ),
                        statusWidget: _StatusWidget(
                          onPress: () => Get.offAllNamed('/welcome'),
                        ),
                      );
                    },
                    autofocus: true,
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text("Continue"),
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

class _StatusWidget extends StatelessWidget {
  const _StatusWidget({Key? key, this.onPress}) : super(key: key);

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
              'Changed Successfully',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                color: AcnooAppColors.k02,
                fontSize: 20.spMax,
                fontWeight: FontWeight.w600,
              ),
            ),
            RSizedBox(height: 16),
            Text(
              'Your password was changed successfully!',
              textAlign: TextAlign.center,
              style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
            ),
            RSizedBox(height: 16),
            Text(
              'Please log in to your account.',
              textAlign: TextAlign.center,
              style: AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
            ),
            RSizedBox(height: 17),
            TextButton(
              onPressed: onPress,
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text('Login'),
            )
          ],
        ),
      ),
    );
  }
}
