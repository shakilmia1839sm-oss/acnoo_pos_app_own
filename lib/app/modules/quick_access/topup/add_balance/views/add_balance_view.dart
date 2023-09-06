import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:unicons/unicons.dart';

import '../controllers/add_balance_controller.dart';

class AddBalanceView extends GetView<AddBalanceController> {
  const AddBalanceView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Balance'),
        actions: [
          CustomBalanceWidget(balance: 0),
          Container(
            height: 32.h,
            width: 32.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AcnooAppColors.kWhite),
            ),
            child: PopupMenuButton(
              child: Icon(MdiIcons.dotsVertical),
              offset: Offset(0, 40),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4)),
              itemBuilder: (context) => [
                PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(
                        IconlyLight.document,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                      RSizedBox.horizontal(8),
                      Text(
                        'Statements',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 16.spMax),
                      ),
                    ],
                  ),
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(
                        IconlyLight.wallet,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                      RSizedBox.horizontal(8),
                      Text(
                        'Add Balance',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 16.spMax),
                      ),
                    ],
                  ),
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(
                        IconlyLight.ticket,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                      RSizedBox.horizontal(8),
                      Text(
                        'Update NID',
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(fontSize: 16.spMax),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          RSizedBox.horizontal(16)
        ],
      ),
      bottomNavigationBar: Container(
        padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
        color: AcnooAppColors.kWhite,
        child: TextButton(
          onPressed: () => controller.handleSubmit(AddBalanceShowSuccess()),
          style: AcnooButtonStyle.kPrimaryTextButton,
          child: Text('Submit'),
        ),
      ),
      body: GetBuilder<AddBalanceController>(
        builder: (controller) => AcnooScaffoldContainer(
          child: Form(
            key: controller.formkey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: SingleChildScrollView(
              padding: REdgeInsets.fromLTRB(24, 18, 24, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Minimum ৳1000 ',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax,
                        color: AcnooAppColors.k05,
                      ),
                    ),
                  ),

                  //Balance Field
                  TextFormField(
                    controller: controller.balanceController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Balance',
                      hintText: 'Ex: ৳500',
                    ),
                    validator: (value) =>
                        AddBalanceValidator.balanceValidator(value),
                  ),
                  RSizedBox.vertical(20),

                  //Payment Method
                  DropdownButtonFormField2(
                    decoration: InputDecoration(
                      labelText: 'Payment Method',
                      hintText: 'Select Payment Method',
                    ),
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(color: AcnooAppColors.k02),
                    iconStyleData:
                        IconStyleData(icon: Icon(UniconsLine.angle_down)),
                    dropdownStyleData: DropdownStyleData(
                      width: 366.w,
                      maxHeight: 300.h,
                    ),
                    value: controller.selectedPaymentType.value,
                    items: controller.paymentType
                        .map((e) => DropdownMenuItem(
                              child: Text(e),
                              value: e,
                            ))
                        .toList(),
                    onChanged: (value) {
                      controller.selectedPaymentType.value = value!;
                      controller.update();
                    },
                  ),
                  RSizedBox.vertical(20),

                  Visibility(
                    visible: controller.selectedPaymentType.value == 'Bank',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bank Information',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 18.spMax,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        RSizedBox.vertical(8),
                        ...controller.bankDetails.entries.map(
                          (e) => AcnooInfoRow(
                            title: e.key,
                            value: e.value,
                            width: 185,
                            titleTextStyle: AcnooTextStyle.kSubtitleText
                                .copyWith(
                                    fontSize: 16.spMax,
                                    color: AcnooAppColors.kParagraphColor),
                            valueTextStyle: AcnooTextStyle.kSubtitleText
                                .copyWith(
                                    fontSize: 16.spMax,
                                    color: AcnooAppColors.kParagraphColor),
                          ),
                        )
                      ],
                    ).marginOnly(bottom: 20.h),
                  ),

                  //Transaction ID
                  TextFormField(
                    controller: controller.transactionIDController,
                    decoration: InputDecoration(
                      labelText: 'Transaction ID',
                      hintText: 'Enter transaction  id',
                    ),
                    validator: (value) =>
                        AddBalanceValidator.transactionIDValidator(value),
                  ),
                  RSizedBox.vertical(20),

                  //Note
                  TextFormField(
                    controller: controller.noteController,
                    decoration: InputDecoration(
                      labelText: 'Note',
                      hintText: 'Enter note',
                    ),
                  ),
                  RSizedBox.vertical(20),

                  //Upload File
                  Visibility(
                    visible: controller.selectedPaymentType.value == 'Bank',
                    child: InputDecorator(
                      decoration: InputDecoration(
                        label: Text(
                          'Upload Document',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 18.spMax,
                            color: AcnooAppColors.k02,
                          ),
                        ),
                        suffixIcon: Icon(FeatherIcons.upload),
                      ),
                      child: Text(
                        'Upload file',
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16.spMax,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AddBalanceShowSuccess extends StatelessWidget {
  const AddBalanceShowSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: REdgeInsets.all(24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: REdgeInsets.symmetric(
            horizontal: (29 * 2) / 2, vertical: (32 + 35) / 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/acnoo_assets/success_2.png',
              height: 102.h,
            ),
            RSizedBox.vertical(30),
            Text(
              'Thank You!',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 30.spMax,
                fontWeight: FontWeight.w600,
              ),
            ),
            RSizedBox.vertical(8),
            Text(
              'We will review the payment & approve it within 1-2 hours.',
              textAlign: TextAlign.center,
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 16.spMax,
                color: AcnooAppColors.kParagraphColor,
              ),
            ),
            RSizedBox.vertical(20),
            RSizedBox(
              height: 48,
              width: 247,
              child: TextButton(
                onPressed: () => Get.offAllNamed('/home'),
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text('Go Back'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
