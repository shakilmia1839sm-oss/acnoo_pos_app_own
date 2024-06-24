import 'package:electronics_pos/services/language/lang_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/welcome_controller.dart';

class WelcomeView extends GetView<WelcomeController> {
  const WelcomeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(),
      body: AcnooScaffoldContainer(
          child: Padding(
        padding: REdgeInsets.fromLTRB(20, 80, 20, 0),
        child: Column(
          children: [
            Container(
              height: 140.h,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image:
                      AssetImage('assets/images/acnoo_assets/splash_logo.png'),
                ),
              ),
            ),
            RSizedBox(height: 109),
            Text(LangKeys.createFreeAccount.tr,
                style: AcnooTextStyle.kHeadingText
                    .copyWith(color: AcnooAppColors.k02)),
            RSizedBox(height: 16),
            Text(
              'Welcome to our platform! To get started, we\ninvite you to create a free account.\nWith an account,',
              textAlign: TextAlign.center,
              style: AcnooTextStyle.kSubtitleText,
            ),
            RSizedBox(height: 32),

            //Login Btn
            TextButton(
                onPressed: () => controller.goToLogin(),
                style: AcnooButtonStyle.kPrimaryTextButton.copyWith(
                    textStyle: MaterialStateProperty.all(AcnooTextStyle
                        .kHeadingText
                        .copyWith(fontSize: 20.sp, color: AcnooAppColors.k02))),
                child: Text('Log In')),
            RSizedBox(height: 16),

            //Register Btn
            TextButton(
                onPressed: () => controller.goToRegistration(),
                style: AcnooButtonStyle.kSecondaryButton.copyWith(
                    textStyle: MaterialStateProperty.all(AcnooTextStyle
                        .kHeadingText
                        .copyWith(fontSize: 18.sp, color: AcnooAppColors.k02))),
                child: Text('Register')),
          ],
        ),
      )),
    );
  }
}
