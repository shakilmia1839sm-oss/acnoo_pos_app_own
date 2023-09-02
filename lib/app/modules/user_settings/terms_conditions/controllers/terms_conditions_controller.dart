import 'package:get/get.dart';

class TermsConditionsController extends GetxController {
  RxList<AcnooTandCModel> AcnooTandCInfo = <AcnooTandCModel>[
    AcnooTandCModel(
        title: 'Acnoo Sales Pro App “Terms and Conditions”',
        description:
            'These terms and conditions (“Terms”) apply to your use of the ISP management app (the “App”), provided by Acnootheme. By using the App, you agree to be bound by these Terms. If you do not agree to these Terms, do not use the App.'),
    AcnooTandCModel(
        title: 'Access to the App',
        description:
            '1.1. We grant you a non-exclusive, non-transferable, revocable license to use the App in accordance with these Terms.\n1.2. You must be at least 18 years old to use the App.\n1.3. You are responsible for providing and maintaining the equipment and internet connection necessary to access and use the App.'),
    AcnooTandCModel(
        title: 'User Accounts',
        description:
            '2.1. You must create an account to use the App.\n2.2. You agree to provide accurate and complete information when creating your account.\n2.3. You are responsible for maintaining the security of your account login information.\n2.4. You agree to notify us immediately if you become aware of any unauthorized access to your account.'),
  ].obs;
}

class AcnooTandCModel {
  String title;
  String description;
  AcnooTandCModel({
    required this.title,
    required this.description,
  });
}
