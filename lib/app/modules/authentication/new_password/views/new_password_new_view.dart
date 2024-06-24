import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/new_password_controller.dart';

class NewPasswordNewView extends StatelessWidget {
  const NewPasswordNewView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetX<NewPasswordController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title:  Text(LangKeys.createNewPassword.tr),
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
                    LangKeys.replaceThePasswordWithANewForONeMoreSecurity.tr,
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      color: AcnooAppColors.kParagraphColor,
                    ),
                  ),
                  const Gap(24),

                  //Password Field
                  TextFormField(
                    obscureText: controller.formController.obscureText.value,
                    controller: controller.passwordController,
                    validator: (value) => controller.formController.validator
                        .validatePassword(value, isRegistrationForm: true),
                    textInputAction: TextInputAction.next,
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
                  const Gap(20),

                  //Confirm Password Field
                  TextFormField(
                    obscureText: controller.formController.obscureText2.value,
                    controller: controller.confirmPasswordController,
                    textInputAction: TextInputAction.done,
                    validator: (value) => controller.formController.validator
                        .validateConfirmPassword(
                            value, controller.passwordController.text),
                    decoration: InputDecoration(
                      labelText: LangKeys.confirmPassword.tr,
                      hintText: '••••••••',
                      suffixIcon: IconButton(
                        onPressed: () => controller.formController
                            .toggleObscure(
                                controller.formController.obscureText2),
                        icon: Icon(controller.formController.obscureText2.value
                            ? UniconsLine.eye_slash
                            : UniconsLine.eye),
                      ),
                    ),
                  ),
                  const Gap(24),

                  // Action Button
                  TextButton(
                    onPressed: () {
                      FocusScope.of(context).unfocus();
                      if (controller.formKey.currentState!.validate()) {
                        controller.handleChangingPassword(
                          loadingWidget: AcnooLoadingWidget(),
                          statusWidget: _StatusWidget(
                            onPress: () => Get.offAllNamed('/welcome'),
                          ),
                        );
                      }
                    },
                    autofocus: true,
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

class _StatusWidget extends StatelessWidget {
  const _StatusWidget({Key? key, this.onPress}) : super(key: key);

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
              Text(
                LangKeys.changedSuccessfully.tr,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  color: AcnooAppColors.k02,
                  fontSize: 20.spMax,
                  fontWeight: FontWeight.w600,
                ),
              ),
              RSizedBox(height: 16),
              Text(
                LangKeys.yourPasswordWasChangeSuccessfully.tr,
                textAlign: TextAlign.center,
                style:
                    AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
              ),
              RSizedBox(height: 16),
              Text(
                LangKeys.pleaseLoginToYourAccount.tr,
                textAlign: TextAlign.center,
                style:
                    AcnooTextStyle.kSubtitleText.copyWith(fontSize: 16.spMax),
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
      ),
    );
  }
}
