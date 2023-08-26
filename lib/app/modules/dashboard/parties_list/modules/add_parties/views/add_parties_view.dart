//TODO:Fix Scrolling behaviour later

import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../widgets/constants.dart';
import '../controllers/add_parties_controller.dart';

class AddPartiesView extends GetView<AddPartiesController> {
  const AddPartiesView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Parties')),

      //Action btn
      bottomNavigationBar: Container(
        padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
        color: AcnooAppColors.kWhite,
        child: TextButton(
          onPressed: () {},
          style: AcnooButtonStyle.kPrimaryTextButton,
          child: Text('Save'),
        ),
      ),

      body: GetBuilder<AddPartiesController>(
        init: AddPartiesController(),
        builder: (controller) => AcnooScaffoldContainer(
          child: Form(
            child: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) => [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: REdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        //Party Name
                        TextFormField(
                          controller: controller.partyNameController,
                          decoration: InputDecoration(
                            labelText: 'Party Name*',
                            hintText: 'Enter party name',
                          ),
                          onChanged: (value) => controller.update(),
                        ),
                        RSizedBox(height: 20),

                        //Party Role
                        Visibility(
                          visible:
                              controller.partyNameController.text.isNotEmpty,
                          child: Column(
                            children: [
                              DropdownButtonFormField2(
                                decoration: InputDecoration(
                                  labelText: 'Party Type*',
                                  hintText: 'Select Party Type',
                                ),
                                style: AcnooTextStyle.kSubtitleText
                                    .copyWith(color: AcnooAppColors.k02),
                                iconStyleData: IconStyleData(
                                    icon: Icon(UniconsLine.angle_down)),
                                dropdownStyleData: DropdownStyleData(
                                  width: 366.w,
                                  maxHeight: 300.h,
                                ),
                                value:
                                    controller.partyRoleController.text.isEmpty
                                        ? null
                                        : controller.partyRoleController.text,
                                items: controller.roles
                                    .map(
                                      (e) => DropdownMenuItem(
                                        child: Text(e),
                                        value: e,
                                      ),
                                    )
                                    .toList(),
                                onChanged: (value) {
                                  controller.partyRoleController.text = value!;
                                  controller.update();
                                },
                              ),
                              RSizedBox(height: 20),
                            ],
                          ),
                        ),

                        //Party Phone Number
                        Visibility(
                          visible: controller
                                  .partyNameController.text.isNotEmpty &&
                              controller.partyRoleController.text.isNotEmpty,
                          child: TextFormField(
                            controller: controller.partyPhoneNumberController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'Phone Number*',
                              hintText: 'Enter Phone number',
                            ),
                            onChanged: (value) => controller.update(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              body: controller.partyPhoneNumberController.text.isEmpty
                  ? SizedBox()
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: AcnooAppColors.kParagraphColor
                                .withOpacity(0.05),
                            border: Border(
                              bottom: BorderSide(color: AcnooAppColors.kLine),
                            ),
                          ),
                          child: TabBar(
                            controller: controller.tabController,
                            labelColor: AcnooAppColors.kPrimary,
                            indicator: BoxDecoration(
                              color: AcnooAppColors.kbg,
                              border: Border(
                                bottom: BorderSide(
                                  color: AcnooAppColors.kPrimary,
                                  width: 1.2,
                                ),
                              ),
                            ),
                            unselectedLabelColor:
                                AcnooAppColors.kParagraphColor,
                            tabs: controller.tabItems
                                .map((e) => Tab(
                                      text: e,
                                    ))
                                .toList(),
                          ),
                        ),
                        Flexible(
                          fit: FlexFit.loose,
                          child: TabBarView(
                            controller: controller.tabController,
                            children: [
                              BalanceTab(),
                              AddressTab(),
                              ReferenceTab(),
                            ],
                          ),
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

class BalanceTab extends GetView<AddPartiesController> {
  const BalanceTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: REdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller.openingBalanceController,
                    decoration: InputDecoration(
                      labelText: 'Opening Balance',
                      hintText: 'Ex. 20',
                    ),
                  ),
                ),
                RSizedBox(width: 14),
                Expanded(
                  child: DropdownButton2(
                    underline: SizedBox(),
                    style: AcnooTextStyle.kSubtitleText
                        .copyWith(color: AcnooAppColors.k03),
                    customButton: InputDecorator(
                      decoration: InputDecoration(
                        suffixIcon: Icon(UniconsLine.angle_down),
                      ),
                      child: Obx(() => Text(controller.balanceType.value)),
                    ),
                    items: [
                      DropdownMenuItem(
                        child: Text('Advanced'),
                        value: 'Advanced',
                      ),
                      DropdownMenuItem(
                        child: Text('Due'),
                        value: 'Due',
                      )
                    ],
                    onChanged: (value) => controller.balanceType.value = value!,
                  ),
                ),
              ],
            ),
            RSizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: controller.creditLimitController,
                    decoration: InputDecoration(
                      labelText: 'Credit Limit',
                      hintText: 'Ex. 20',
                    ),
                  ),
                ),
                RSizedBox(width: 14),
                Expanded(
                  child: TextFormField(
                    controller: controller.asOfDateController,
                    readOnly: true,
                    onTap: () => showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2023),
                      lastDate: DateTime(2024),
                    ).then(
                      (selectedDate) => controller.asOfDateController.text =
                          DateFormat('dd/MM/yyyy').format(selectedDate!),
                    ),
                    decoration: InputDecoration(
                      labelText: 'As of Date',
                      hintText: 'Select date',
                      suffixIcon: Icon(IconlyLight.calendar),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AddressTab extends GetView<AddPartiesController> {
  const AddressTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: REdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Address 1',
                hintText: 'Enter balance',
              ),
            ),
            RSizedBox(height: 20),
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Email',
                hintText: 'Enter Email',
              ),
            ),
            RSizedBox(height: 20),
            Text(
              'NID/ Passport*',
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 14.spMax, fontWeight: FontWeight.w500),
            ),
            RSizedBox(height: 8),
            DottedBorder(
              color: AcnooAppColors.k03,
              radius: Radius.circular(4),
              dashPattern: [5, 5, 5],
              borderType: BorderType.RRect,
              child: Container(
                padding: REdgeInsets.symmetric(horizontal: 160, vertical: 38),
                child: Container(
                  height: 44.h,
                  width: 44.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AcnooAppColors.kPrimary,
                  ),
                  child: Icon(
                    BootstrapIcons.camera,
                    size: 20.spMax,
                    color: AcnooAppColors.kWhite,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ReferenceTab extends GetView<AddPartiesController> {
  const ReferenceTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: REdgeInsets.fromLTRB(24, 16, 24, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text.rich(
              TextSpan(
                text: 'Reference  ',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 20.sp,
                  color: AcnooAppColors.k02,
                  fontWeight: FontWeight.w600,
                ),
                children: [
                  TextSpan(
                    text: '(1 to 3)',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                      fontSize: 20.sp,
                      color: AcnooAppColors.k03,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            RSizedBox(height: 8),

            //Reference Counter
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Reference - 1',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AcnooAppColors.k03,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  style: ButtonStyle(
                    foregroundColor: MaterialStateColor.resolveWith(
                        (states) => AcnooAppColors.k06),
                    textStyle:
                        MaterialStateProperty.all(AcnooTextStyle.kSubtitleText),
                  ),
                  child: Text('Remove'),
                )
              ],
            ),
            RSizedBox(height: 8 * 2),
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Full Name*',
                hintText: 'Enter full name',
              ),
            ),
            RSizedBox(height: 20),
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Mobile Number*',
                hintText: 'Enter mobile number',
              ),
            ),
            RSizedBox(height: 20),
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Email',
                hintText: 'Enter email',
              ),
            ),
            RSizedBox(height: 20),
            TextFormField(
              decoration: InputDecoration(
                labelText: 'Address',
                hintText: 'Enter address',
              ),
            ),
            RSizedBox(height: 20),
            Text(
              'NID/ Passport*',
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(fontSize: 14.spMax, fontWeight: FontWeight.w500),
            ),
            RSizedBox(height: 8),
            DottedBorder(
              color: AcnooAppColors.k03,
              radius: Radius.circular(4),
              dashPattern: [5, 5, 5],
              borderType: BorderType.RRect,
              child: Container(
                padding: REdgeInsets.symmetric(horizontal: 160, vertical: 38),
                child: Container(
                  height: 44.h,
                  width: 44.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AcnooAppColors.kPrimary,
                  ),
                  child: Icon(
                    BootstrapIcons.camera,
                    size: 20.spMax,
                    color: AcnooAppColors.kWhite,
                  ),
                ),
              ),
            ),
            RSizedBox(height: 8 * 2),

            //Add Reference Button
            InkWell(
              child: Row(
                children: [
                  Icon(
                    Icons.add_circle_outline,
                    color: AcnooAppColors.kPrimary,
                  ),
                  RSizedBox(width: 8),
                  Text('Add Reference')
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
