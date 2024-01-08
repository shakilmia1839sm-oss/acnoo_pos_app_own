import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:searchfield/searchfield.dart';
import 'package:unicons/unicons.dart';

import '../../../../../data/business/parties/parties_model.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../../widgets/success_dialog.dart';
import '../controllers/due_collection_controller.dart';

class DueCollectionView extends StatelessWidget {
  const DueCollectionView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<DueCollectionController>(
      init: DueCollectionController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(title: Text('Due Collection')),

          //Action Button
          bottomNavigationBar: Visibility(
            visible: !controller.isLoading.value,
            child: Container(
              padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
              color: AcnooAppColors.kWhite,
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      style: AcnooButtonStyle.kTertiaryButton,
                      child: Text('Cancel'),
                    ),
                  ),
                  RSizedBox.horizontal(20),
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        if (controller.formKey.currentState!.validate()) {
                          controller.handleDueCollect(
                            statusWidget: StatusDialog(
                              message: 'Due Collect Successfull',
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Get.back(closeOverlays: true),
                                  style: AcnooButtonStyle.kPrimaryTextButton,
                                  child: Text('Go Back'),
                                ),
                              ],
                            ),
                            loadingWidget: AcnooLoadingWidget(),
                          );
                        }
                      },
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text('Save'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          body: AcnooScaffoldContainer(
            child: controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        children: [
                          Padding(
                            padding: REdgeInsets.all(24),
                            child: Column(
                              children: [
                                //Invoice & Date
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    //Invoice
                                    Expanded(
                                      child: controller.singleCollect
                                          ? InputDecorator(
                                              decoration: InputDecoration(
                                                hintText: 'Invoice',
                                                labelText: 'Invoice',
                                              ),
                                              child: Text(
                                                  // controller
                                                  //       .dueData.value?.invoice ??
                                                  ''),
                                            )
                                          : DropdownButtonFormField2(
                                              key:
                                                  controller.invoiceDropdownKey,
                                              buttonStyleData: ButtonStyleData(
                                                  width: 0,
                                                  padding: EdgeInsets.zero),
                                              decoration: InputDecoration(
                                                hintText: 'Invoice',
                                                labelText: 'Invoice',
                                              ),
                                              iconStyleData: IconStyleData(
                                                icon: Icon(
                                                    FeatherIcons.chevronDown),
                                                iconSize: 16.sp,
                                              ),
                                              items: List.generate(
                                                controller.partyDueData.length,
                                                (index) => DropdownMenuItem(
                                                  child: Obx(() => Text(
                                                      // controller
                                                      //         .partyDueData[
                                                      //             index]
                                                      //         .invoice ??
                                                      '')),
                                                  value: controller
                                                          .singleCollect
                                                      ? controller.dueData.value
                                                      : controller
                                                          .partyDueData[index],
                                                ),
                                              ),
                                              // value: controller.singleCollect
                                              //     ? controller.dueData.value
                                              //     : null,
                                              onChanged: (value) {
                                                // controller.invoiceDueAmount(
                                                //     value?.payableDueAmount);
                                                // controller.dueAmount(
                                                //     value?.payableDueAmount);
                                                // controller.dueData(value);
                                                // controller.paidAmountController
                                                //     .clear();
                                              },
                                              validator: (value) {
                                                if (value == null) {
                                                  return "Please Select Due Invoice";
                                                }

                                                return null;
                                              },
                                            ),
                                    ),
                                    RSizedBox.horizontal(16),

                                    //Date
                                    Expanded(
                                      child: TextFormField(
                                        controller: controller.dateController,
                                        // style: AcnooTextStyle.kSubtitleText.copyWith(
                                        //   fontSize: 12.spMax,
                                        // ),
                                        readOnly: true,
                                        decoration: InputDecoration(
                                          labelText: 'Date',
                                          hintText: 'Select Date',
                                          suffixIconConstraints: BoxConstraints(
                                              minWidth: 16 * 1.5),
                                        ),
                                        onTap: () => showDatePicker(
                                          context: context,
                                          initialDate: DateTime.now(),
                                          firstDate: DateTime(2023),
                                          lastDate: DateTime(2024),
                                        ).then(
                                          (value) =>
                                              controller.dateController.text =
                                                  DateFormat('dd MMM YYYY')
                                                      .format(value!),
                                        ),
                                      ),
                                    ),

                                    //Time
                                    RSizedBox.horizontal(16),
                                    Expanded(
                                      child: TextFormField(
                                        controller: controller.timeController,
                                        readOnly: true,
                                        decoration: InputDecoration(
                                          labelText: 'Time',
                                          hintText: 'Enter Time',
                                          // suffixIcon: Icon(
                                          //   MdiIcons.clockOutline,
                                          //   size: 18.sp,
                                          // ),
                                          // suffixIconConstraints:
                                          //     BoxConstraints(minWidth: 16 * 1.5),
                                        ),
                                        onTap: () => showTimePicker(
                                          context: context,
                                          initialTime: TimeOfDay.now(),
                                        ).then(
                                          (value) => controller.timeController
                                              .text = value!.format(context),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                RSizedBox.vertical(20),

                                Column(
                                  children: [
                                    //Party Due
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
                                          'Party Due:  ',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            color: AcnooAppColors.k03,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          // '\$${controller.partyDueData.fold<num>(0, (previousValue, element) => previousValue + (element.payableDueAmount ?? 0))}',

                                          '',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            color: switch (controller
                                                .selectedParty
                                                .value
                                                ?.balanceInfo
                                                ?.openingBalanceType) {
                                              "Advance" => AcnooAppColors.k10,
                                              "Due" => AcnooAppColors.k05,
                                              _ => AcnooAppColors.k05
                                            },
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    RSizedBox(height: 6),

                                    //Party List
                                    SearchField<Party>(
                                      controller:
                                          controller.partyListController,
                                      enabled: !controller.singleCollect,
                                      inputType: TextInputType.name,
                                      searchInputDecoration: InputDecoration(
                                        labelText: 'Parties*',
                                        hintText: 'Select Parties',
                                      ),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return "Please select a party";
                                        }
                                        return null;
                                      },
                                      maxSuggestionsInViewPort: 4,
                                      scrollbarAlwaysVisible: false,
                                      offset: Offset(0, kToolbarHeight),
                                      itemHeight: (57 + 10).h,
                                      emptyWidget: Padding(
                                        padding: REdgeInsets.symmetric(
                                            horizontal: 16, vertical: 10),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Party not found',
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                fontSize: 15.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AcnooAppColors.k02,
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.add_circle,
                                                  color:
                                                      AcnooAppColors.kPrimary,
                                                  size: 20.sp,
                                                ),
                                                RSizedBox(width: 4),
                                                Text(
                                                  'Add New',
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
                                                      .copyWith(
                                                    fontSize: 15.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color:
                                                        AcnooAppColors.kPrimary,
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                      suggestions: [
                                        //First Item
                                        SearchFieldListItem(
                                          '',
                                          item: null,
                                          child: Padding(
                                            padding: REdgeInsets.symmetric(
                                                horizontal: 16, vertical: 10),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Showing saved Parties',
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
                                                      .copyWith(
                                                    fontSize: 15.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: AcnooAppColors.k02,
                                                  ),
                                                ),
                                                InkWell(
                                                  onTap: () async {
                                                    FocusScope.of(context)
                                                        .unfocus();
                                                    controller
                                                        .selectedParty(null);
                                                    controller
                                                        .partyListController
                                                        .clear();
                                                    await Get.toNamed(
                                                            '/parties-list')!
                                                        .then((value) {
                                                      controller
                                                          .getDuePartyList();
                                                      controller.update();
                                                    });
                                                  },
                                                  child: Padding(
                                                    padding:
                                                        REdgeInsets.fromLTRB(
                                                            8, 12, 0, 12),
                                                    child: Row(
                                                      children: [
                                                        Icon(
                                                          Icons.add_circle,
                                                          color: AcnooAppColors
                                                              .kPrimary,
                                                          size: 20.sp,
                                                        ),
                                                        RSizedBox(width: 4),
                                                        Text(
                                                          'Add New',
                                                          style: AcnooTextStyle
                                                              .kSubtitleText
                                                              .copyWith(
                                                            fontSize: 15.sp,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            color:
                                                                AcnooAppColors
                                                                    .kPrimary,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),

                                        //Parties List
                                        ...controller.duePartyList
                                            .map(
                                              (party) => SearchFieldListItem(
                                                party.name!,
                                                item: party,
                                                child: Padding(
                                                  padding:
                                                      REdgeInsets.symmetric(
                                                          horizontal: 10),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            party.name!,
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 14.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: Color(
                                                                  0xff1A1A1A),
                                                            ),
                                                          ),
                                                          RSizedBox(height: 4),
                                                          Text(
                                                            party.phone ?? '',
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 13.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color:
                                                                  AcnooAppColors
                                                                      .k03,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .end,
                                                        children: [
                                                          Text(
                                                            'Balance',
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 13.sp,
                                                              color:
                                                                  AcnooAppColors
                                                                      .k03,
                                                            ),
                                                          ),
                                                          RSizedBox(height: 4),
                                                          Text(
                                                            "\$${(party.balance ?? 0).abs()}",
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 13.sp,
                                                              color: switch (party
                                                                  .balanceInfo
                                                                  ?.openingBalanceType) {
                                                                "Advance" =>
                                                                  AcnooAppColors
                                                                      .k10,
                                                                "Due" =>
                                                                  AcnooAppColors
                                                                      .k05,
                                                                _ =>
                                                                  AcnooAppColors
                                                                      .k05
                                                              },
                                                            ),
                                                          )
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            )
                                            .toList(),
                                      ],
                                      onSuggestionTap: (selected) {
                                        FocusScope.of(context).unfocus();

                                        if (selected.item != null) {
                                          if (selected.item !=
                                              controller.selectedParty.value) {
                                            controller.dueAmount(0);
                                            controller.invoiceDueAmount(0);
                                            controller
                                                .invoiceDropdownKey.currentState
                                                ?.reset();

                                            controller
                                                .selectedParty(selected.item);
                                            controller
                                                .getPartyDue(selected.item);
                                          } else {
                                            return;
                                          }
                                        }
                                      },
                                    ),
                                    RSizedBox(height: 20),
                                  ],
                                ),
                                RSizedBox(height: 20),

                                //Reference Optional
                                TextFormField(
                                  decoration: InputDecoration(
                                    labelText: 'Reference (Optional)',
                                    hintText: 'Enter Reference',
                                  ),
                                ),
                                RSizedBox.vertical(20),

                                //Due Overview
                                Container(
                                  padding: REdgeInsets.fromLTRB(10, 10, 10, 22),
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    color: AcnooAppColors.kbg2,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: AcnooAppColors.kLine,
                                      width: 1.2,
                                      strokeAlign:
                                          BorderSide.strokeAlignOutside,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      //Total Due Amount
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Invoice Due',
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 16.spMax,
                                              color: AcnooAppColors.k02,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Obx(() => Text(
                                                '\$${AcnooUtils.numberFormatter(inputNumber: controller.invoiceDueAmount.value)}',
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 16.spMax,
                                                  color: AcnooAppColors.k09,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              )),
                                        ],
                                      ),
                                      const Gap(12),

                                      //Received Amount
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Received',
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 16.spMax,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          RSizedBox(
                                            width: 178,
                                            child: TextFormField(
                                              controller: controller
                                                  .paidAmountController,
                                              keyboardType:
                                                  TextInputType.number,
                                              textAlign: TextAlign.end,
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .allow(
                                                  RegExp(r'^\d*\.?\d{0,2}'),
                                                )
                                              ],
                                              decoration: AcnooInputDecoration
                                                  .kUnstyledTextField
                                                  .copyWith(
                                                hintText: 'Ex. 1000',
                                              ),
                                              onChanged: (value) => controller
                                                  .handleDueCalculation(value),
                                              validator: (value) {
                                                if (value == null ||
                                                    value.isEmpty) {
                                                  return "Please Enter Amount";
                                                }
                                                return null;
                                              },
                                              onTap: () => AcnooUtils
                                                  .clearIfZero(controller
                                                      .paidAmountController),
                                            ),
                                          )
                                        ],
                                      ),
                                      RSizedBox.vertical(16),

                                      //Due Amount
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Total Due',
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 16.spMax,
                                              color: AcnooAppColors.k09,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Obx(() => Text(
                                                '\$${AcnooUtils.numberFormatter(inputNumber: controller.dueAmount.value)}',
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 16.spMax,
                                                  color: AcnooAppColors.k09,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              )),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          //Payment Type
                          Container(
                            padding: REdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              border: Border.symmetric(
                                horizontal:
                                    BorderSide(color: AcnooAppColors.kLine),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      'Payment Type',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 14,
                                        color: AcnooAppColors.k03,
                                      ),
                                    ),
                                    RSizedBox(width: 6),
                                    Icon(
                                      IconlyBold.wallet,
                                      size: 20.sp,
                                      color: AcnooAppColors.kPrimary,
                                    ),
                                  ],
                                ),
                                DropdownButton2(
                                  underline: SizedBox(),
                                  customButton: Container(
                                    margin: REdgeInsets.symmetric(vertical: 14),
                                    padding: REdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: AcnooAppColors.kLine,
                                      ),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Row(
                                      children: [
                                        Text(controller.selectedPaymentType
                                                .value?.name ??
                                            ''),
                                        RSizedBox(width: 6),
                                        Icon(
                                          UniconsLine.angle_down,
                                          size: 16.sp,
                                          color: AcnooAppColors.k03,
                                        ),
                                      ],
                                    ),
                                  ),
                                  dropdownStyleData: DropdownStyleData(
                                    width: 135,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 13.spMax,
                                      color: AcnooAppColors.kParagraphColor),
                                  value: controller.selectedPaymentType.value,
                                  items: controller.paymentTypeRepo.paymentTypes
                                      .where(
                                          (element) => element.name != "Loan")
                                      .map(
                                        (paymentType) => DropdownMenuItem(
                                          child: Text(paymentType.name),
                                          value: paymentType,
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (value) {
                                    controller.selectedPaymentType(value);
                                    controller.update();
                                  },
                                )
                              ],
                            ),
                          ),

                          // Mobile Banking
                          Visibility(
                            visible:
                                controller.selectedPaymentType.value?.id == 4,
                            child: Column(
                              children: [
                                // Bank Accounts Dropdown
                                DropdownButtonFormField2<int?>(
                                  hint: Text('Select Bank'),
                                  decoration: InputDecoration(
                                    labelText: 'Bank Account',
                                  ),
                                  style: AcnooDropdownStyle.textStyle,
                                  iconStyleData: AcnooDropdownStyle.iconStyle,
                                  dropdownStyleData:
                                      AcnooDropdownStyle.dropdownStyle,
                                  buttonStyleData:
                                      AcnooDropdownStyle.buttonStyle,
                                  items: [
                                    //First Item
                                    AcnooDropdownStyle.firstItem<int?>(
                                      title: 'Select Bank',
                                      actionTitle: '+ Add New',
                                      onTap: () async {
                                        controller.selectedBank = null;
                                        await Get.offNamed(
                                          '/bank-accounts',
                                        )?.then((value) => controller.update());
                                      },
                                    ),

                                    // Bank List
                                    ...controller.bankRepo.bankList
                                        .where(
                                          (element) => element.type != 'Bank',
                                        )
                                        .toList(growable: true)
                                        .map(
                                          (mobileBank) => DropdownMenuItem(
                                            child: Text(mobileBank.name),
                                            value: mobileBank.id,
                                          ),
                                        )
                                        .toList(growable: true),
                                  ],
                                  value: controller.selectedMobileBank,
                                  onChanged: (value) {
                                    controller.selectedMobileBank = value;
                                    controller.update();
                                  },
                                  validator: (value) {
                                    if (value == null) {
                                      return "Please select bank";
                                    }
                                    return null;
                                  },
                                ),
                                const Gap(16),

                                // Transaction ID
                                TextFormField(
                                  controller: controller
                                      .mobileBankTransactionIDController,
                                  decoration: InputDecoration(
                                    labelText: 'Transaction ID',
                                    hintText: 'Enter Transaction ID',
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Please enter transaction id";
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ).paddingOnly(top: 16, left: 20, right: 20),
                          ),

                          //Bank
                          Visibility(
                            visible:
                                controller.selectedPaymentType.value?.id == 2,
                            child: Column(
                              children: [
                                // Bank Accounts Dropdown
                                DropdownButtonFormField2<int?>(
                                  hint: Text('Select Bank'),
                                  decoration: InputDecoration(
                                    labelText: 'Bank Account',
                                  ),
                                  style: AcnooDropdownStyle.textStyle,
                                  iconStyleData: AcnooDropdownStyle.iconStyle,
                                  dropdownStyleData:
                                      AcnooDropdownStyle.dropdownStyle,
                                  buttonStyleData:
                                      AcnooDropdownStyle.buttonStyle,
                                  items: [
                                    //First Item
                                    AcnooDropdownStyle.firstItem<int?>(
                                      title: 'Select Bank',
                                      actionTitle: '+ Add New',
                                      onTap: () async {
                                        controller.selectedBank = null;
                                        await Get.offNamed(
                                          '/bank-accounts',
                                        )?.then((value) => controller.update());
                                      },
                                    ),

                                    // Bank List
                                    ...controller.bankRepo.bankList
                                        .where(
                                          (element) => element.type == 'Bank',
                                        )
                                        .toList(growable: true)
                                        .map(
                                          (mobileBank) => DropdownMenuItem(
                                            child: Text(mobileBank.name),
                                            value: mobileBank.id,
                                          ),
                                        )
                                        .toList(growable: true),
                                  ],
                                  value: controller.selectedBank,
                                  onChanged: (value) {
                                    controller.selectedBank = value;
                                    controller.update();
                                  },
                                  validator: (value) {
                                    if (value == null) {
                                      return "Please select bank";
                                    }
                                    return null;
                                  },
                                ),
                                const Gap(16),

                                // Transaction ID
                                TextFormField(
                                  controller:
                                      controller.bankTransactionIDController,
                                  decoration: InputDecoration(
                                    labelText: 'Transaction ID',
                                    hintText: 'Enter Transaction ID',
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Please enter transaction id";
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ).paddingOnly(top: 16, left: 20, right: 20),
                          ),

                          //Cheque
                          Visibility(
                            visible:
                                controller.selectedPaymentType.value?.name ==
                                    'Cheque',
                            child: Padding(
                              padding: REdgeInsets.fromLTRB(24, 24, 24, 12),
                              child: TextFormField(
                                decoration: InputDecoration(
                                  labelText: 'Cheque No.',
                                  hintText: 'Enter Cheque No.',
                                ),
                              ),
                            ),
                          ),

                          //Description & Image
                          Padding(
                            padding: REdgeInsets.symmetric(
                                vertical: 12, horizontal: 20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 7,
                                  child: RSizedBox(
                                    height: 72,
                                    child: TextFormField(
                                      controller:
                                          controller.descriptionController,
                                      maxLines: 2,
                                      decoration: InputDecoration(
                                        labelText: 'Description',
                                        hintText: 'Add note',
                                      ),
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    RSizedBox(width: 10),
                                    InkWell(
                                      onTap: () => showDialog(
                                        context: context,
                                        builder: (context) =>
                                            AcnooImagePickerPopup(
                                          galleryImage: () =>
                                              controller.pickImage(false),
                                          cameraImage: () =>
                                              controller.pickImage(true),
                                        ),
                                      ),
                                      child: Container(
                                        padding: REdgeInsets.all(22),
                                        decoration: BoxDecoration(
                                          image: controller.image.value != null
                                              ? DecorationImage(
                                                  fit: BoxFit.cover,
                                                  image: FileImage(
                                                    controller.image.value!,
                                                  ),
                                                )
                                              : null,
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          border: Border.all(
                                            color: AcnooAppColors.kLine,
                                          ),
                                        ),
                                        child: Icon(
                                          IconlyBold.camera,
                                          size: 24.sp,
                                          color: AcnooAppColors.k03,
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
