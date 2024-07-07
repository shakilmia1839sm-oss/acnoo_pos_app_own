import 'package:flutter/material.dart';

import 'package:bootstrap_icons/bootstrap_icons.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/helpers/number_formatter.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/add_parties_controller.dart';
part '../widgets/add_parties_drawer.dart';

class AddPartiesView extends StatelessWidget {
  const AddPartiesView({super.key});

  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<AddPartiesController>(
      init: AddPartiesController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          key: controller.scaffoldKey,
          appBar: AppBar(
            title: Text(
              controller.isEditMode
                  ? LangKeys.editParty.tr
                  : LangKeys.addParty.tr,
            ),
            actions: [
              // Settings Drawer Button
              IconButton(
                onPressed: () =>
                    controller.scaffoldKey.currentState?.openEndDrawer(),
                icon: Icon(
                  IconlyLight.setting,
                  size: 24,
                ),
              ),
            ],
          ),

          bottomNavigationBar: Container(
            color: AcnooAppColors.kWhite,
            padding: REdgeInsets.symmetric(
              horizontal: _screenXPadding,
              vertical: _screenYPadding,
            ),
            child: TextButton(
              onPressed: () async {
                if (controller.formKey.currentState!.validate()) {
                  var _status = await (controller.isEditMode
                      ? controller.handleUpdatingParty(
                          loadingWidget: AcnooLoadingWidget(),
                        )
                      : controller.handleAddingParty(
                          loadingWidget: AcnooLoadingWidget(),
                        ));

                  if (_status != null) {
                    return showScaffoldToast(
                      context: context,
                      message: _status,
                    );
                  }

                  Get.back(result: {"updated": true});
                }
              },
              style: AcnooButtonStyle.kPrimaryTextButton,
              child: Text(controller.isEditMode
                  ? LangKeys.update.tr
                  : LangKeys.save.tr),
            ),
          ),

          // Settings Drawer
          endDrawer: __AddPartiesDrawerSettings(controller: controller),
          onEndDrawerChanged: (isOpened) {
            controller.handleSavingSettings(
              isOpened: isOpened,
              onError: (error) => showScaffoldToast(
                context: context,
                message: error,
              ),
            );
          },

          body: AcnooScaffoldContainer(
            child: Form(
              key: controller.formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Party Required Info Field
                    __buildRequiredFields(context, controller).marginSymmetric(
                      horizontal: _screenXPadding,
                      vertical: _screenYPadding,
                    ),

                    // Party Tabbar
                    Visibility(
                      visible: controller.selectedPartyType != null ||
                          controller.partyPhoneController.text.isNotEmpty,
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
                          tabs: [
                            LangKeys.balance.tr,
                            LangKeys.address.tr,
                            LangKeys.reference.tr,
                          ].map((_tab) => Tab(child: Text(_tab))).toList(),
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
                          onTap: (value) {
                            controller.tabIndex = value;
                            FocusManager.instance.primaryFocus?.unfocus();
                            controller.update();
                          },
                          unselectedLabelColor: AcnooAppColors.kParagraphColor,
                        ),
                      ),
                    ),

                    // Party TabBarView
                    Visibility(
                      visible: controller.selectedPartyType != null ||
                          controller.partyPhoneController.text.isNotEmpty,
                      child: [
                        __BalanceTab(controller: controller),
                        __AddressTab(controller: controller),
                        __ReferenceTab(controller: controller),
                      ][controller.tabIndex]
                          .marginSymmetric(
                        horizontal: _screenXPadding,
                        vertical: _screenYPadding,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget __buildRequiredFields(
    BuildContext context,
    AddPartiesController controller,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Party Name
        TextFormField(
          controller: controller.partyNameController,
          decoration: InputDecoration(
            labelText: LangKeys.partyNames.tr,
            hintText: LangKeys.enterPartyName.tr,
          ),
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return LangKeys.partyNameIsRequired.tr;
            }
            return null;
          },
          onChanged: (value) => controller.update(),
        ).marginOnly(bottom: 16.h),

        // Party Type
        Visibility(
          visible: controller.partyNameController.text.isNotEmpty ||
              controller.selectedPartyType != null,
          child: DropdownButtonFormField2<int?>(
            style: AcnooDropdownStyle.textStyle,
            iconStyleData: AcnooDropdownStyle.iconStyle,
            buttonStyleData: AcnooDropdownStyle.buttonStyle,
            dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
            menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
            decoration: InputDecoration(
              labelText: LangKeys.partyTypes.tr,
              hintText: LangKeys.selectPartyType.tr,
            ),
            items: [
              if (!controller.isEditMode ||
                  controller.editPartyValue?.partyType == '1') ...[
                DropdownMenuItem(
                  child: Text(LangKeys.supplier.tr),
                  value: 1,
                ),
              ],
              if (!controller.isEditMode ||
                  (controller.isEditMode &&
                      controller.editPartyValue?.partyType != '1')) ...[
                DropdownMenuItem(
                  child: Text(LangKeys.dealer.tr),
                  value: 2,
                ),
                DropdownMenuItem(
                  child: Text(LangKeys.retailer.tr),
                  value: 3,
                ),
                DropdownMenuItem(
                  child: Text(LangKeys.wholeSeller.tr),
                  value: 4,
                ),
              ],
            ],
            value: controller.selectedPartyType,
            onChanged: (value) {
              controller.selectedPartyType = value;
              controller.update();
            },
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) {
              if (value == null) {
                return LangKeys.partyTypeIsRequired.tr;
              }
              return null;
            },
          ).marginOnly(bottom: 16.h),
        ),

        // Party Phone Number
        Visibility(
          visible: controller.selectedPartyType != null,
          child: TextFormField(
            controller: controller.partyPhoneController,
            decoration: InputDecoration(
              labelText: LangKeys.phoneNumbers.tr,
              hintText: LangKeys.enterPartyPhoneNumber.tr,
            ),
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return LangKeys.partyPhoneNumberIsRequired.tr;
              }
              return null;
            },
          ),
        ),
      ],
    );
  }
}

class __BalanceTab extends StatelessWidget {
  const __BalanceTab({
    super.key,
    required this.controller,
  });

  final AddPartiesController controller;

  @override
  Widget build(BuildContext context) {
    final _showCreditLimit =
        (controller.drawerSettings["balance"]?["credit_limit"] ?? false);
    final _showAsOfDate =
        (controller.drawerSettings["balance"]?["date"] ?? false);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Opening Balance
            Flexible(
              child: TextFormField(
                controller: controller.openingBalanceController,
                enabled: !controller.isEditMode &&
                    !(controller.editPartyValue?.hasTransaction ?? false),
                decoration: InputDecoration(
                  labelText: LangKeys.openingBalance.tr,
                  hintText: LangKeys.enterBalance.tr,
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [AcnooInputNumberFormatter.commaSeparator],
              ).marginOnly(right: 16.w),
            ),

            // Balance Type
            Flexible(
              child: DropdownButtonFormField2<String?>(
                style: AcnooDropdownStyle.textStyle,
                iconStyleData: AcnooDropdownStyle.iconStyle,
                buttonStyleData: AcnooDropdownStyle.buttonStyle,
                dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
                decoration: InputDecoration(
                  labelText: LangKeys.balanceType.tr,
                  hintText: LangKeys.selectBalanceType.tr,
                ),
                value: controller.selectedBalanceType,
                items: [LangKeys.advance.tr, LangKeys.due.tr]
                    .map((balType) => DropdownMenuItem<String?>(
                        child: Text(balType), value: balType))
                    .toList(),
                onChanged:
                    // (controller.isEditMode &&
                    //         (controller.editPartyValue?.hasTransaction ?? false))
                    //     ? null:
                    (value) {
                  controller.selectedBalanceType = value;
                  controller.update();
                },
              ),
            )
          ],
        ),
        Visibility(
          visible: _showCreditLimit || _showAsOfDate,
          child: Row(
            children: [
              // Credit Limit
              Visibility(
                visible: _showCreditLimit,
                child: Flexible(
                  child: TextFormField(
                    controller: controller.creditLimitController,
                    decoration: InputDecoration(
                      labelText: LangKeys.creditLimit.tr,
                      hintText: LangKeys.enterCreditLimit.tr,
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      AcnooInputNumberFormatter.commaSeparator,
                    ],
                    validator: (value) {
                      if (value == null ||
                          controller.openingBalanceController.text.isEmpty) {
                        return null;
                      }

                      if (value.isNotEmpty &&
                          controller.selectedBalanceType == 'Due') {
                        final _creditLimit =
                            num.tryParse(value.removeComma) ?? 0;

                        final partyBalance = controller.isEditMode
                            ? (controller.editPartyValue?.balance?.abs() ?? 0)
                            : num.tryParse(controller.openingBalanceController
                                    .text.removeComma) ??
                                0;

                        if (_creditLimit < partyBalance) {
                          final _dueBalanceType = controller.isEditMode
                              ? "party due"
                              : "opening due";
                          return 'Credit limit must be greater than $_dueBalanceType balance';
                        }
                      }

                      return null;
                    },
                  ).marginOnly(right: (_showAsOfDate ? 16 : 0).w),
                ),
              ),

              // As of Date
              Visibility(
                visible: _showAsOfDate,
                child: Expanded(
                  child: TextFormField(
                    readOnly: true,
                    controller: controller.asOfDateController,
                    decoration: InputDecoration(
                      labelText: LangKeys.asOfDate.tr,
                      hintText: LangKeys.selectDate.tr,
                    ),
                    onTap: () => showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2014),
                      lastDate: DateTime(2035),
                    ).then(
                      (selectedDate) => selectedDate == null
                          ? null
                          : controller.asOfDateController.text =
                              DateFormat('dd/MM/yyyy').format(selectedDate),
                    ),
                  ),
                ),
              )
            ],
          ).marginOnly(top: 16.h),
        )
      ],
    );
  }
}

class __AddressTab extends StatelessWidget {
  const __AddressTab({super.key, required this.controller});
  final AddPartiesController controller;

  @override
  Widget build(BuildContext context) {
    bool _isDisabled =
        !((controller.drawerSettings["address"]?["address"] ?? false) ||
            (controller.drawerSettings["address"]?["email"] ?? false) ||
            (controller.drawerSettings["address"]?["nid_passport"] ?? false));

    if (_isDisabled) {
      return Text(
        '${LangKeys.addressSettingIsDisabled.tr}\n${LangKeys.fromDrawerSetting.tr}.',
        textAlign: TextAlign.center,
      ).marginSymmetric(vertical: 24.h);
    } else {
      final _showAddress =
          (controller.drawerSettings["address"]?["address"] ?? false);
      final _showEmail =
          (controller.drawerSettings["address"]?["email"] ?? false);

      final _showNID =
          (controller.drawerSettings["address"]?["nid_passport"] ?? false);
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Party Address
          Visibility(
            visible: _showAddress,
            child: TextFormField(
              controller: controller.partyAddressController,
              decoration: InputDecoration(
                labelText: LangKeys.address.tr,
                hintText: LangKeys.enterPartyAddress.tr,
              ),
              keyboardType: TextInputType.streetAddress,
            ).marginOnly(bottom: 16.h),
          ),

          // Party Email Address
          Visibility(
            visible: _showEmail,
            child: TextFormField(
              controller: controller.partyEmailController,
              decoration: InputDecoration(
                labelText: LangKeys.email.tr,
                hintText: LangKeys.enterPartyEmailAddress.tr,
              ),
              keyboardType: TextInputType.streetAddress,
            ).marginOnly(bottom: 16.h),
          ),

          // Party NID Image
          Visibility(
            visible: _showNID,
            child: Text(
              LangKeys.nidOrPassword.tr,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ).marginOnly(bottom: 8.h),
          ),

          Visibility(
            visible: _showNID,
            child: DottedBorder(
              color: AcnooAppColors.k03,
              radius: Radius.circular(4.r),
              dashPattern: [5, 5, 5],
              strokeCap: StrokeCap.round,
              borderType: BorderType.RRect,
              child: AspectRatio(
                aspectRatio: 322.w / 204.h,
                child: InkWell(
                  onTap: () => showDialog(
                    context: context,
                    builder: (context) => AcnooImagePickerPopup(
                      cameraImage: () async => await controller
                          .addNidPassportImage(
                            initImage: controller.partyNidImage,
                            isCamera: true,
                          )
                          .then((value) => controller.partyNidImage = value)
                          .then((value) => controller.update()),
                      galleryImage: () async => await controller
                          .addNidPassportImage(
                            initImage: controller.partyNidImage,
                          )
                          .then((value) => controller.partyNidImage = value)
                          .then((value) => controller.update()),
                    ),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      image: controller.partyNidImage != null
                          ? DecorationImage(
                              fit: BoxFit.fitWidth,
                              image: FileImage(controller.partyNidImage!),
                            )
                          : controller.editPartyValue?.nidPassportImage != null
                              ? DecorationImage(
                                  image: NetworkImage(
                                    controller.apiConf.imageBaseUrl +
                                        controller
                                            .editPartyValue!.nidPassportImage!,
                                  ),
                                  fit: BoxFit.fitWidth,
                                )
                              : null,
                    ),
                    child: Container(
                      height: 36.w,
                      width: 36.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AcnooAppColors.kPrimary,
                      ),
                      child: Icon(
                        BootstrapIcons.camera,
                        size: 20.sp,
                        color: AcnooAppColors.kWhite,
                      ),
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
}

class __ReferenceTab extends StatelessWidget {
  const __ReferenceTab({super.key, required this.controller});
  final AddPartiesController controller;

  @override
  Widget build(BuildContext context) {
    bool _isDisabled =
        !(controller.drawerSettings["reference"]?["reference"] ?? false);
    if (_isDisabled) {
      return Text(
        '${LangKeys.referenceSettingIsDisabled.tr}\n${LangKeys.fromDrawerSetting.tr}',
        textAlign: TextAlign.center,
      ).marginSymmetric(vertical: 24.h);
    } else {
      return Form(
        key: controller.refFormKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Reference Counter
            Flexible(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text.rich(
                  TextSpan(
                    text: '${LangKeys.reference.tr}  ',
                    children: [
                      TextSpan(
                        text: '(${controller.partyReferences.length} of 3)',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 18.sp,
                              color: AcnooAppColors.kParagraphColor,
                            ),
                      ),
                    ],
                  ),
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 20.sp,
                      ),
                ),
              ),
            ),
            const RSizedBox(height: 12),

            // Reference List
            ...List.generate(controller.partyReferences.length, (index) {
              final _reference = controller.partyReferences[index];
              return Padding(
                padding: REdgeInsets.only(
                  top: index == 0 ? 10 : 0,
                  bottom: 10,
                ),
                child: __buildReferenceTile(
                  context,
                  isEditing: _reference?.editing,
                  refName: _reference?.name ?? '',
                  refMobileNumber: _reference?.phone ?? '',
                  onEdit: () => controller.setRefEditFields(_reference?.id),
                  onDelete: () {
                    controller.partyReferences.removeWhere(
                      (element) => element?.id == _reference?.id,
                    );
                    controller.update();
                  },
                ),
              );
            }),

            // Reference Field
            Flexible(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  LangKeys.addReference.tr,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 18.sp,
                      ),
                ).marginOnly(bottom: 10.h),
              ),
            ),

            // Reference Full Name
            TextFormField(
              controller: controller.referenceFullNameController,
              decoration: InputDecoration(
                labelText: LangKeys.fullName.tr,
                hintText: LangKeys.enterFullName.tr,
              ),
              keyboardType: TextInputType.name,
              // autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return LangKeys.referenceNameIsRequired.tr;
                }
                return null;
              },
            ).marginOnly(bottom: 16.h),

            // Reference Mobile Number
            TextFormField(
              controller: controller.referencePhoneNumberController,
              decoration: InputDecoration(
                labelText: LangKeys.mobileNumber.tr,
                hintText: LangKeys.enterMobileNumber.tr,
              ),
              keyboardType: TextInputType.phone,
              // autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return LangKeys.referenceMobileNumberIsRequired.tr;
                }
                return null;
              },
            ).marginOnly(bottom: 16.h),

            // Reference Email
            TextFormField(
              controller: controller.referenceEmailAddressController,
              decoration: InputDecoration(
                labelText: LangKeys.email.tr,
                hintText: LangKeys.enterEmail.tr,
              ),
              keyboardType: TextInputType.emailAddress,
            ).marginOnly(bottom: 16.h),

            // Reference Address
            TextFormField(
              controller: controller.referenceAddressController,
              decoration: InputDecoration(
                labelText: LangKeys.address.tr,
                hintText: LangKeys.enterAddress.tr,
              ),
              keyboardType: TextInputType.streetAddress,
            ).marginOnly(bottom: 16.h),

            // Reference NID
            Text(
              LangKeys.nidOrPassword.tr,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ).marginOnly(bottom: 8.h),

            DottedBorder(
              color: AcnooAppColors.k03,
              radius: Radius.circular(4.r),
              dashPattern: [5, 5, 5],
              strokeCap: StrokeCap.round,
              borderType: BorderType.RRect,
              child: AspectRatio(
                aspectRatio: 322.w / 204.h,
                child: InkWell(
                  onTap: () => showDialog(
                    context: context,
                    builder: (context) => AcnooImagePickerPopup(
                      cameraImage: () async => await controller
                          .addNidPassportImage(
                            initImage: controller.referenceNidImage,
                            isCamera: true,
                          )
                          .then((value) => controller.referenceNidImage = value)
                          .then((value) => controller.update()),
                      galleryImage: () async => await controller
                          .addNidPassportImage(
                            initImage: controller.referenceNidImage,
                          )
                          .then((value) => controller.referenceNidImage = value)
                          .then((value) => controller.update()),
                    ),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      image: controller.referenceNidImage != null
                          ? DecorationImage(
                              fit: BoxFit.fitWidth,
                              image: FileImage(controller.referenceNidImage!),
                            )
                          : controller.referenceEditModel?.nidPassImage != null
                              ? DecorationImage(
                                  image: NetworkImage(
                                    controller.apiConf.imageBaseUrl +
                                        controller
                                            .referenceEditModel!.nidPassImage!,
                                  ),
                                  fit: BoxFit.fitWidth,
                                )
                              : null,
                    ),
                    child: Container(
                      height: 36.w,
                      width: 36.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AcnooAppColors.kPrimary,
                      ),
                      child: Icon(
                        BootstrapIcons.camera,
                        size: 20.sp,
                        color: AcnooAppColors.kWhite,
                      ),
                    ),
                  ),
                ),
              ),
            ).marginOnly(bottom: 16.h),

            // Add Reference
            InkWell(
              onTap: () {
                if (controller.refFormKey.currentState!.validate()) {
                  var _status = (controller.referenceEditModel == null
                      ? controller.handlePartyReference(
                          refName: controller.referenceFullNameController.text,
                          refPhone:
                              controller.referencePhoneNumberController.text,
                          refEmail:
                              controller.referenceEmailAddressController.text,
                          refAddress:
                              controller.referenceAddressController.text,
                          refNidImage: controller.referenceNidImage,
                        )
                      : controller.handleEditPartyReference(
                          refName: controller.referenceFullNameController.text,
                          refPhone:
                              controller.referencePhoneNumberController.text,
                          refEmail:
                              controller.referenceEmailAddressController.text,
                          refAddress:
                              controller.referenceAddressController.text,
                          refNidImage: controller.referenceNidImage,
                        ));

                  if (_status != null) {
                    showScaffoldToast(context: context, message: _status);
                  }
                }

                controller.update();
              },
              child: Row(
                children: [
                  Icon(
                    Icons.add_circle_outline,
                    color: AcnooAppColors.kPrimary,
                  ).marginOnly(right: 6.h),
                  Text(
                    controller.referenceEditModel == null
                        ? LangKeys.addReference.tr
                        : LangKeys.updateReference.tr,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            )
          ],
        ),
      );
    }
  }

  Widget __buildReferenceTile(
    BuildContext context, {
    required String refName,
    required String refMobileNumber,
    required void Function() onEdit,
    required void Function() onDelete,
    bool? isEditing,
  }) {
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(
          color: AcnooAppColors.kLine,
        ),
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  refName,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 16.sp,
                        color: AcnooAppColors.k02,
                      ),
                ),
                Text(
                  refMobileNumber,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 14.sp,
                        color: AcnooAppColors.kParagraphColor,
                      ),
                ),
              ],
            ),
          ),
          (isEditing ?? false)
              ? const SizedBox.shrink()
              : Row(
                  children: [
                    IconButton(
                      onPressed: onEdit,
                      icon: Icon(
                        IconlyLight.edit,
                        size: 20.sp,
                        color: AcnooAppColors.k09,
                      ),
                      visualDensity: const VisualDensity(
                        horizontal: -4,
                        vertical: -4,
                      ),
                    ),
                    IconButton(
                      onPressed: onDelete,
                      icon: Icon(
                        IconlyLight.delete,
                        size: 20.sp,
                        color: AcnooAppColors.k06,
                      ),
                      visualDensity: const VisualDensity(
                        horizontal: -4,
                        vertical: -4,
                      ),
                    )
                  ],
                )
        ],
      ),
    );
  }
}
