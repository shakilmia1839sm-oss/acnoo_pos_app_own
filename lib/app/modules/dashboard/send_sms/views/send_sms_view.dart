import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/send_sms_controller.dart';

class SendSmsView extends GetView<SendSmsController> {
  const SendSmsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: controller.isVerified.value
            ? AppBar()
            : AppBar(
                leadingWidth: 135.w,
                leading: Row(
                  children: [
                    IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(Icons.arrow_back),
                    ),
                    Text(
                      'SMS',
                      style:
                          AcnooTextStyle.kHeadingText.copyWith(fontSize: 18.sp),
                    )
                  ],
                ),
                actions: [
                  Row(
                    children: [
                      Container(
                        height: 35.h,
                        width: 111.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AcnooAppColors.kWhite.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(55),
                          border: Border.all(color: AcnooAppColors.kWhite),
                        ),
                        child: Obx(() => Text(
                              'SMS Left: ${controller.smsLeft}',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.sp,
                                color: AcnooAppColors.kWhite,
                              ),
                            )),
                      ),
                      ConstrainedBox(
                          constraints: BoxConstraints(minWidth: 55.w)),
                      Center(
                        child: Padding(
                          padding: REdgeInsets.only(right: 24),
                          child: Text.rich(
                            TextSpan(
                              children: [
                                WidgetSpan(
                                    child: Icon(Icons.history, size: 20.sp)),
                                TextSpan(
                                  // recognizer: TapGestureRecognizer()
                                  //   ..onTap =
                                  //       () => Get.toNamed(Routes.SMS_HISTORY),
                                  text: " History",
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.sp,
                                    color: AcnooAppColors.kWhite,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
        body: controller.isVerified.value
            ? AcnooScaffoldContainer(
                child: Padding(
                padding: REdgeInsets.all(24),
                child: IDVerifyView(),
              ))
            : AcnooScaffoldContainer(
                topBar: Padding(
                  padding: REdgeInsets.only(top: 24, bottom: 16),
                  child: RSizedBox(
                    height: 40,
                    child: ListView(
                      physics: BouncingScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      children: controller.tabTitle
                          .map((title) => InkWell(
                                onTap: () =>
                                    Get.dialog(AcnooContactListDialog()),
                                child: Container(
                                  margin: REdgeInsets.only(
                                      left: controller.tabTitle.first == title
                                          ? 24
                                          : 0,
                                      right: 12),
                                  padding: REdgeInsets.symmetric(
                                      horizontal: 14, vertical: 9),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                          color: AcnooAppColors.kLine)),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Icon(IconlyBold.add_user,
                                          size: 16.sp,
                                          color: AcnooAppColors.k03),
                                      RSizedBox(width: 4),
                                      Text(
                                        title,
                                        style: AcnooTextStyle.kHeadingText
                                            .copyWith(
                                                fontSize: 16.sp,
                                                color: AcnooAppColors.k03),
                                      )
                                    ],
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                  ),
                ),
                child: ListView(
                  padding: REdgeInsets.fromLTRB(24, 0, 24, 0),
                  children: [
                    TextFormField(
                        keyboardType: TextInputType.number,
                        controller: controller.phoneController,
                        onEditingComplete: () =>
                            controller.addFromTextField(context),
                        decoration: InputDecoration(
                            counterText: '',
                            hintText: 'Enter Phone number',
                            suffixIcon: Padding(
                              padding: REdgeInsets.all(8.0),
                              child: Container(
                                height: 40.h,
                                width: 40.w,
                                decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AcnooAppColors.kbg),
                                child: Padding(
                                  padding: REdgeInsets.all(8.0),
                                  child: Image.asset(
                                      'assets/images/acnoo_assets/phone-book.png'),
                                ),
                              ),
                            ))),
                    RSizedBox(height: 8),
                    Obx(
                      () => Visibility(
                        visible: controller.selectedContact.length >
                            controller.smsLeft.value,
                        child: Text.rich(
                          TextSpan(
                            text:
                                'You have ${controller.smsLeft} SMS, selected ${controller.selectedContact.length} SMS! Your package is low\n',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.sp,
                                color: const Color(0xffEB5757)),
                            children: [
                              TextSpan(
                                text: 'Buy Now',
                                style: AcnooTextStyle.kHeadingText.copyWith(
                                    fontSize: 14.sp,
                                    color: const Color(0xffEB5757),
                                    decoration: TextDecoration.underline),
                                // recognizer: TapGestureRecognizer()
                                //   ..onTap = () => Get.toNamed(Routes.BUY_SMS),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    Visibility(
                        visible: controller.selectedContact.length >
                            controller.smsLeft.value,
                        child: RSizedBox(height: 12)),
                    Obx(() => Visibility(
                          visible: controller.selectedContact.isNotEmpty,
                          child: RSizedBox(
                            height: 33,
                            child: ListView.builder(
                                physics: BouncingScrollPhysics(),
                                scrollDirection: Axis.horizontal,
                                itemCount: controller.selectedContact.length,
                                itemBuilder: (context, index) => Container(
                                      alignment: Alignment.center,
                                      margin: REdgeInsets.only(right: 10),
                                      padding:
                                          REdgeInsets.symmetric(horizontal: 14),
                                      decoration: BoxDecoration(
                                          color: AcnooAppColors.kbg2,
                                          borderRadius:
                                              BorderRadius.circular(30.r)),
                                      child: Row(
                                        children: [
                                          Text(controller.selectedContact[index]
                                                  .fullName.isEmpty
                                              ? controller
                                                      .selectedContact[index]
                                                      .phoneNumber ??
                                                  ''
                                              : controller
                                                  .selectedContact[index]
                                                  .fullName),
                                          RSizedBox(width: 8),
                                          InkWell(
                                            onTap: () => controller
                                                .selectedContact
                                                .removeAt(index),
                                            child: Icon(
                                              MdiIcons.closeCircle,
                                              size: 16.sp,
                                              color: Colors.red,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )),
                          ),
                        )),
                    RSizedBox(height: 12),

                    //--------Message---------//
                    TextFormField(
                      maxLines: 3,
                      maxLength: 500,
                      onChanged: (value) =>
                          controller.writtenChar.value = value.length,
                      decoration: InputDecoration(
                          counter: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              '${controller.writtenChar} Character I 500 character/Message)',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 13.sp, color: AcnooAppColors.k03),
                            ),
                          ),
                          hintText: 'Plaese Pay your due  :150,000 Thanks'),
                    ),
                    RSizedBox(height: 30),
                    TextButton(
                        onPressed: () {},
                        style: AcnooButtonStyle.kPrimaryTextButton,
                        child: Text('Send Message')),
                    RSizedBox(height: 24),
                    Padding(
                      padding: REdgeInsets.symmetric(horizontal: 24),
                      child: Container(
                        height: 54.h,
                        padding: REdgeInsets.fromLTRB(24, 6, 6, 6),
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(68),
                          border: Border.all(color: AcnooAppColors.k05),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Your SMS left: ${controller.smsLeft.value}',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 14.sp,
                                color: AcnooAppColors.k02,
                              ),
                            ),
                            InkWell(
                              // onTap: () => Get.toNamed(Routes.BUY_SMS),
                              child: Container(
                                padding: REdgeInsets.symmetric(horizontal: 14),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: AcnooAppColors.k05,
                                  shape: BoxShape.rectangle,
                                  borderRadius: BorderRadius.circular(60),
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      'Buy SMS',
                                      style:
                                          AcnooTextStyle.kHeadingText.copyWith(
                                        fontSize: 14.sp,
                                        color: AcnooAppColors.kWhite,
                                      ),
                                    ),
                                    Icon(
                                      UniconsLine.arrow_right,
                                      size: 24.sp,
                                      color: AcnooAppColors.kWhite,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

//ID Verification Alert Sceen//
class IDVerifyView extends StatelessWidget {
  const IDVerifyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Identity Verify',
            style: AcnooTextStyle.kHeadingText
                .copyWith(fontSize: 20.sp, color: AcnooAppColors.k02)),
        SizedBox(height: 8.h),
        Text(
          'You need to identity verify before buying messages',
          style: AcnooTextStyle.kSubtitleText
              .copyWith(fontSize: 15.sp, color: AcnooAppColors.k03),
        ),
        SizedBox(height: 32.h),

        //Add Document Section
        Container(
          padding: REdgeInsets.symmetric(horizontal: 15, vertical: 24),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AcnooAppColors.kLine,
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundColor: AcnooAppColors.kPrimary,
                    foregroundColor: AcnooAppColors.kWhite,
                    child: Icon(MdiIcons.cardAccountDetails, size: 24.sp),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    "Goverment ID",
                    style: AcnooTextStyle.kHeadingText
                        .copyWith(fontSize: 20.sp, color: AcnooAppColors.k02),
                  )
                ],
              ),
              SizedBox(height: 8.h),
              SizedBox(
                  width: 336.w,
                  child: Text(
                      "Take a driver's license,\nnational identity card or passport photo",
                      textAlign: TextAlign.center,
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.sp, color: AcnooAppColors.k03))),
              SizedBox(height: 16.h),
              InkWell(
                onTap: () => Get.toNamed('/id-verification'),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      MdiIcons.plusCircleOutline,
                      size: 20.sp,
                      color: AcnooAppColors.kPrimary,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Add Docoment',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                          decoration: TextDecoration.underline,
                          fontSize: 16.spMax,
                          color: AcnooAppColors.kPrimary),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        RSizedBox.vertical(50),
        Image.asset(
          'assets/images/acnoo_assets/id_verify.png',
          width: 368.w,
          fit: BoxFit.cover,
        )
      ],
    );
  }
}

//---------Contact List Dialog---------//

class AcnooContactListDialog extends GetView<SendSmsController> {
  const AcnooContactListDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: REdgeInsets.all(20),
      child: Padding(
        padding: REdgeInsets.fromLTRB(16, 24, 16, 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(() => Text.rich(TextSpan(
                        text: '${controller.selectedContact.length}',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 13.sp, color: AcnooAppColors.k02),
                        children: [
                          TextSpan(
                              text: ' Selected',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 12.sp, color: AcnooAppColors.k03)),
                        ]))),
                RSizedBox(width: 40),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Customer Contact',
                        style: AcnooTextStyle.kHeadingText.copyWith(
                            fontSize: 16.sp, color: AcnooAppColors.k02),
                      ),
                      InkResponse(
                          onTap: () => Get.close(1), child: Icon(Icons.close)),
                    ],
                  ),
                )
              ],
            ),
            RSizedBox(height: 20),
            //--------Search Field---------//
            TextFormField(
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03),
              decoration: InputDecoration(
                  contentPadding: REdgeInsets.all(16),
                  hintText: 'Search here...',
                  hintStyle: AcnooTextStyle.kSubtitleText
                      .copyWith(fontSize: 16.sp, color: AcnooAppColors.k03),
                  border: OutlineInputBorder(
                      borderSide: BorderSide(color: AcnooAppColors.kLine),
                      borderRadius: BorderRadius.circular(30)),
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AcnooAppColors.kLine),
                      borderRadius: BorderRadius.circular(30)),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: AcnooAppColors.k02),
                      borderRadius: BorderRadius.circular(30))),
            ),
            RSizedBox(height: 20),
            Expanded(
                child: ListView.builder(
                    physics: BouncingScrollPhysics(),
                    itemCount: controller.customerList.length,
                    itemBuilder: (context, index) {
                      final contact = controller.customerList[index];
                      return InkWell(
                        onTap: () => controller.selectContact(contact),
                        child: Container(
                          padding: REdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(),
                                  RSizedBox(width: 12),
                                  Text.rich(TextSpan(
                                      text: contact.fullName,
                                      style: AcnooTextStyle.kSubtitleText
                                          .copyWith(
                                              height: 2.h,
                                              fontSize: 14.sp,
                                              color: AcnooAppColors.k02),
                                      children: [
                                        TextSpan(
                                            text: "\n${contact.phoneNumber}",
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                                    fontSize: 12.sp,
                                                    color: AcnooAppColors.k03))
                                      ]))
                                ],
                              ),
                              Obx(() => Icon(
                                    controller.selectedContact.contains(contact)
                                        ? Icons.check_circle
                                        : Icons.circle_outlined,
                                    color: AcnooAppColors.kPrimary,
                                  ))
                            ],
                          ),
                        ),
                      );
                    })),

            TextButton(
                onPressed: () {
                  Get.close(1);
                  controller.selectedContact.refresh();
                },
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text('Continue'))
          ],
        ),
      ),
    );
  }
}
