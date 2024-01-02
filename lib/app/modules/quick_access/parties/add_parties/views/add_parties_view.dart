import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/add_parties_controller.dart';

class AddPartiesView extends StatelessWidget {
  const AddPartiesView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddPartiesController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Text(controller.isEditMode ? 'Edit Parties' : 'Add Parties'),
        ),

        //Action btn
        bottomNavigationBar: Container(
          padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
          color: AcnooAppColors.kWhite,
          child: TextButton(
            onPressed: () {
              if (!controller.formKey.currentState!.validate()) {
                return;
              }

              if (controller.tabController.index == 0) {
                // If the current tab is 0, validate the balance form.
                if (controller.openingBalanceController.text.isEmpty) {
                  return;
                }
              } else {
                // If the current tab is not 0 and opening balance is empty, go to index 0.
                if (controller.openingBalanceController.text.isEmpty) {
                  controller.tabController.animateTo(0);
                  return;
                }
              }

              // Check if editRefModel is not null.
              if (!controller.isAllRefFieldsEmpty()) {
                showScaffoldToast(
                  context: context,
                  message: 'Please Save All References',
                );
                return;
              }

              // Call handleUpdateParties or handleAddParties based on isEditMode.
              if (controller.isEditMode) {
                controller.handleUpdateParties(
                  loadingWidget: AcnooLoadingWidget(),
                );
              } else {
                controller.handleAddParties(
                  loadingWidget: AcnooLoadingWidget(),
                );
              }
            },
            style: AcnooButtonStyle.kPrimaryTextButton,
            child: Text('Save'),
          ),
        ),

        body: AcnooScaffoldContainer(
          child: Form(
            key: controller.formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  //Basic Info
                  Padding(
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
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter party name";
                            }
                            return null;
                          },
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
                                value: controller.selectedPartyType,
                                items: List.generate(
                                  controller.roles.length,
                                  (index) => DropdownMenuItem(
                                    child: Text(controller.roles[index]),
                                    value: index + 1,
                                  ),
                                ),
                                onChanged: (value) {
                                  controller.selectedPartyType = value;
                                  controller.update();
                                },
                                validator: (value) {
                                  if (value == null) {
                                    return "Please select party type";
                                  }
                                  return null;
                                },
                              ),
                              RSizedBox(height: 20),
                            ],
                          ),
                        ),

                        //Party Phone Number
                        Visibility(
                          visible:
                              controller.partyNameController.text.isNotEmpty &&
                                  controller.selectedPartyType != null,
                          child: TextFormField(
                            controller: controller.partyPhoneNumberController,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              labelText: 'Phone Number*',
                              hintText: 'Enter Phone number',
                            ),
                            onChanged: (value) => controller.update(),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter phone number";
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  //Additional Info
                  Visibility(
                    visible: controller.partyNameController.text.isNotEmpty &&
                        controller.partyPhoneNumberController.text.isNotEmpty &&
                        controller.selectedPartyType != null,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AcnooAppColors.kbg2,
                        border: Border(
                          bottom: BorderSide(
                            color: AcnooAppColors.kLine,
                          ),
                        ),
                      ),
                      child: TabBar(
                        controller: controller.tabController,
                        labelColor: AcnooAppColors.kPrimary,
                        indicator: BoxDecoration(
                          color: AcnooAppColors.kPrimary.withOpacity(0.05),
                          border: Border(
                            bottom: BorderSide(
                              color: AcnooAppColors.kPrimary,
                              width: 1.2,
                            ),
                          ),
                        ),
                        unselectedLabelColor: AcnooAppColors.kParagraphColor,
                        tabs: controller.tabItems
                            .map((e) => Tab(
                                  text: e,
                                ))
                            .toList(),
                      ),
                    ),
                  ),

                  Visibility(
                    visible: controller.partyNameController.text.isNotEmpty &&
                        controller.partyPhoneNumberController.text.isNotEmpty &&
                        controller.selectedPartyType != null,
                    child: Padding(
                      padding: REdgeInsets.all(24),
                      child: switch (controller.tabController.index) {
                        0 => BalanceTab(controller: controller),
                        1 => AddressTab(controller: controller),
                        2 => ReferenceTab(controller: controller),
                        _ => SizedBox(),
                      },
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

class BalanceTab extends StatelessWidget {
  const BalanceTab({super.key, required this.controller});
  final AddPartiesController controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Opening Balance
            Expanded(
              child: TextFormField(
                controller: controller.openingBalanceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Opening Balance',
                  hintText: 'Ex. 20',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter balance";
                  }
                  return null;
                },
                onTap: () =>
                    AcnooUtils.clearIfZero(controller.openingBalanceController),
              ),
            ),
            RSizedBox(width: 14),

            //Balance Type
            Expanded(
              child: DropdownButton2(
                underline: SizedBox(),
                style: AcnooTextStyle.kSubtitleText
                    .copyWith(color: AcnooAppColors.k02),
                customButton: InputDecorator(
                  decoration: InputDecoration(
                    suffixIcon: Icon(UniconsLine.angle_down),
                  ),
                  child: Text(controller.selectedBalanceType!,
                      style: AcnooTextStyle.kSubtitleText),
                ),
                value: controller.selectedBalanceType,
                items: [
                  DropdownMenuItem(
                    child: Text('Advance'),
                    value: 'Advance',
                  ),
                  DropdownMenuItem(
                    child: Text('Due'),
                    value: 'Due',
                  )
                ],
                onChanged: (value) {
                  controller.selectedBalanceType = value;
                  controller.update();
                },
              ),
            ),
          ],
        ),
        RSizedBox(height: 20),
        Row(
          children: [
            //Credit Limit
            Expanded(
              child: TextFormField(
                controller: controller.creditLimitController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Credit Limit',
                  hintText: 'Ex. 20',
                ),
                onTap: () =>
                    AcnooUtils.clearIfZero(controller.creditLimitController),
              ),
            ),
            RSizedBox(width: 14),

            //As Of Date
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
                  (selectedDate) {
                    if (selectedDate != null) {
                      controller.selectedAsOfDate = selectedDate;
                      controller.asOfDateController.text =
                          DateFormat('dd/MM/yyyy').format(selectedDate);
                    }
                  },
                ),
                decoration: InputDecoration(
                  labelText: 'As of Date',
                  hintText: 'Select date',
                ),
              ),
            )
          ],
        ),
      ],
    );
  }
}

class AddressTab extends StatelessWidget {
  const AddressTab({super.key, required this.controller});
  final AddPartiesController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextFormField(
          controller: controller.partyAddressController,
          keyboardType: TextInputType.streetAddress,
          decoration: InputDecoration(
            labelText: 'Address 1',
            hintText: 'Enter balance',
          ),
        ),
        RSizedBox(height: 20),
        TextFormField(
          controller: controller.partyEmailController,
          keyboardType: TextInputType.emailAddress,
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
          strokeCap: StrokeCap.round,
          borderType: BorderType.RRect,
          child: AspectRatio(
            aspectRatio: 322 / 204,
            child: Container(
              // height: 204,
              // width: double.maxFinite,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                image: controller.partyNidPassportImage.value != null
                    ? DecorationImage(
                        fit: BoxFit.fitWidth,
                        image: FileImage(
                          controller.partyNidPassportImage.value!,
                        ),
                      )
                    : controller.editPartyValue?.nidPassportImage != null
                        ? DecorationImage(
                            image: NetworkImage(
                              controller.apiConf.imageBaseUrl +
                                  'storage/' +
                                  controller.editPartyValue!.nidPassportImage!,
                            ),
                            fit: BoxFit.fitWidth,
                          )
                        : null,
              ),
              child: InkWell(
                onTap: () => showDialog(
                  context: context,
                  builder: (context) => AcnooImagePickerPopup(
                    galleryImage: () => controller.addNidPassportImage(
                      initImage: controller.partyNidPassportImage,
                    ),
                    cameraImage: () => controller.addNidPassportImage(
                      initImage: controller.partyNidPassportImage,
                      isCamera: true,
                    ),
                  ),
                ),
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
          ),
        )
      ],
    );
  }
}

class ReferenceTab extends StatelessWidget {
  const ReferenceTab({super.key, required this.controller});
  final AddPartiesController controller;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.referenceFormKey,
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
                  text: '(${controller.partyReferences.length} to 3)',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 20.sp,
                    color: AcnooAppColors.k03,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Gap(8),

          //Reference Counter
          Visibility(
            visible: controller.partyReferences.isNotEmpty,
            child: Column(
              children:
                  List.generate(controller.partyReferences.length, (index) {
                final reference = controller.partyReferences[index];
                return Padding(
                  padding: EdgeInsets.only(
                    bottom:
                        index + 1 == controller.partyReferences.length ? 0 : 8,
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kLine,
                        width: 1.4,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: ListTile(
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 16),
                      visualDensity:
                          VisualDensity(horizontal: -4, vertical: -4),
                      title: Text(
                        reference.name,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        reference.phone,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontSize: 14,
                          color: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                      trailing: reference.editing
                          ? Text('Editing')
                          : Material(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  InkWell(
                                    onTap: () => controller
                                        .setReferenceFields(reference.id!),
                                    child: Icon(
                                      IconlyLight.edit,
                                      color: AcnooAppColors.k09,
                                    ),
                                  ),
                                  const Gap(14),
                                  InkWell(
                                    onTap: () => controller
                                        .handleDeleteReference(reference.id!),
                                    child: Icon(
                                      IconlyLight.delete,
                                      color: AcnooAppColors.k06,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
                );
              }),
            ),
          ),
          RSizedBox(height: 8 * 2),
          TextFormField(
            controller: controller.referenceFullNameController,
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              labelText: 'Full Name*',
              hintText: 'Enter full name',
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter full name";
              }
              return null;
            },
          ),
          RSizedBox(height: 20),
          TextFormField(
            controller: controller.referencePhoneNumberController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              labelText: 'Mobile Number*',
              hintText: 'Enter mobile number',
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please enter mobile number";
              }
              return null;
            },
          ),
          RSizedBox(height: 20),
          TextFormField(
            controller: controller.referenceEmailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: 'Email',
              hintText: 'Enter email',
            ),
          ),
          RSizedBox(height: 20),
          TextFormField(
            controller: controller.referenceAddressController,
            keyboardType: TextInputType.streetAddress,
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
            child: AspectRatio(
              aspectRatio: 322 / 204,
              child: Container(
                // height: 120.h,
                // width: 366.w,
                padding: REdgeInsets.all(38),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  image: controller.refNidPassportImage.value != null
                      ? DecorationImage(
                          fit: BoxFit.fitWidth,
                          image: FileImage(
                            controller.refNidPassportImage.value!,
                          ),
                        )
                      : controller.editRefModel.value?.nidPassImage != null
                          ? DecorationImage(
                              image: NetworkImage(
                                controller.apiConf.imageBaseUrl +
                                    'storage/' +
                                    controller
                                        .editRefModel.value!.nidPassImage!,
                              ),
                              fit: BoxFit.fitWidth,
                            )
                          : null,
                ),
                child: InkWell(
                  onTap: () => showDialog(
                    context: context,
                    builder: (context) => AcnooImagePickerPopup(
                      galleryImage: () => controller.addNidPassportImage(
                        initImage: controller.refNidPassportImage,
                      ),
                      cameraImage: () => controller.addNidPassportImage(
                        initImage: controller.refNidPassportImage,
                        isCamera: true,
                      ),
                    ),
                  ),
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
            ),
          ),
          RSizedBox(height: 8 * 2),

          //Add Reference Button
          InkWell(
            onTap: () {
              if (controller.referenceFormKey.currentState!.validate()) {
                FocusScope.of(context).unfocus();
                controller.editRefModel.value == null
                    ? controller.handleAddReference(
                        fullName: controller.referenceFullNameController.text,
                        mobileNumber:
                            controller.referencePhoneNumberController.text,
                        email: controller.referenceEmailController.text,
                        nidPassportImage: controller.refNidPassportImage.value,
                        address: controller.referenceAddressController.text,
                      )
                    : controller.handleEditingReference(
                        fullName: controller.referenceFullNameController.text,
                        mobileNumber:
                            controller.referencePhoneNumberController.text,
                        email: controller.referenceEmailController.text,
                        nidPassportImage: controller.refNidPassportImage.value,
                        address: controller.referenceAddressController.text,
                      );
              }
            },
            child: Row(
              children: [
                Icon(
                  Icons.add_circle_outline,
                  color: AcnooAppColors.kPrimary,
                ),
                RSizedBox(width: 8),
                Text(
                  controller.editRefModel.value != null
                      ? 'Update Reference'
                      : 'Add Reference',
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
