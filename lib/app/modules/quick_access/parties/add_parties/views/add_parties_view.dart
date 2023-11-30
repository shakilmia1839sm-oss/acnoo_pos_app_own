import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/constants.dart';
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
              if (controller.formKey.currentState!.validate()) {
                if (controller.tabController.index == 0) {
                  // If the current tab is 0, validate the balance form.
                  if (controller.balanceFormKey.currentState!.validate()) {
                    if (controller.isEditMode) {
                      controller.handleUpdateParties(
                        loadingWidget: Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color: AcnooAppColors.kPrimary,
                            size: 50,
                          ),
                        ),
                      );
                    } else {
                      controller.handleAddParties(
                        loadingWidget: Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color: AcnooAppColors.kPrimary,
                            size: 50,
                          ),
                        ),
                      );
                    }
                  }
                } else {
                  // If the current tab is not 0, handle according to conditions.
                  if (controller.openingBalanceController.text.isEmpty) {
                    // If opening balance is empty, go to index 0.
                    controller.tabController.animateTo(0);
                  } else {
                    // Otherwise, call handleAddParties.
                    if (controller.isEditMode) {
                      controller.handleUpdateParties(
                        loadingWidget: Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color: AcnooAppColors.kPrimary,
                            size: 50,
                          ),
                        ),
                      );
                    } else {
                      controller.handleAddParties(
                        loadingWidget: Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color: AcnooAppColors.kPrimary,
                            size: 50,
                          ),
                        ),
                      );
                    }
                  }
                }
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
                        0 => BalanceTab(),
                        1 => AddressTab(),
                        2 => ReferenceTab(),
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
  const BalanceTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddPartiesController>(
      builder: (controller) => Form(
        key: controller.balanceFormKey,
        child: Column(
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
                        controller.selectedAsOfDate = selectedDate;
                        controller.asOfDateController.text =
                            DateFormat('yyyy-MM-dd').format(selectedDate!);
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
        ),
      ),
    );
  }
}

class AddressTab extends StatelessWidget {
  const AddressTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddPartiesController>(
      builder: (controller) => Column(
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
            borderType: BorderType.RRect,
            child: Container(
              height: 120.h,
              width: 366.w,
              padding: REdgeInsets.all(38),
              decoration: BoxDecoration(
                image: controller.partyNidPassportImage.value != null
                    ? DecorationImage(
                        fit: BoxFit.cover,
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
                            fit: BoxFit.cover,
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
          )
        ],
      ),
    );
  }
}

class ReferenceTab extends StatelessWidget {
  const ReferenceTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddPartiesController>(
      builder: (controller) => Form(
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
            RSizedBox(height: 8),

            //Reference Counter
            Visibility(
              visible: controller.partyReferences.isNotEmpty,
              child: Column(
                children: List.generate(
                  controller.partyReferences.length,
                  (index) => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        controller.partyReferences[index].name,
                        style: AcnooTextStyle.kSubtitleText.copyWith(
                          fontWeight: FontWeight.w500,
                          color: AcnooAppColors.k03,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          controller.partyReferences.removeAt(index);
                          controller.update();
                        },
                        style: ButtonStyle(
                          foregroundColor: MaterialStateColor.resolveWith(
                              (states) => AcnooAppColors.k06),
                          textStyle: MaterialStateProperty.all(
                            AcnooTextStyle.kSubtitleText,
                          ),
                        ),
                        child: Text('Remove'),
                      )
                    ],
                  ),
                ),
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
              child: Container(
                height: 120.h,
                width: 366.w,
                padding: REdgeInsets.all(38),
                decoration: BoxDecoration(
                  image: controller.refNidPassportImage.value != null
                      ? DecorationImage(
                          fit: BoxFit.cover,
                          image: FileImage(
                            controller.refNidPassportImage.value!,
                          ),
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
            RSizedBox(height: 8 * 2),

            //Add Reference Button
            InkWell(
              onTap: () {
                if (controller.referenceFormKey.currentState!.validate()) {
                  controller.handleAddReference(
                    fullName: controller.referenceFullNameController.text,
                    mobileNumber:
                        controller.referencePhoneNumberController.text,
                    email: controller.referenceEmailController.text,
                    nidPassportImage: controller.refNidPassportImage.value,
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
