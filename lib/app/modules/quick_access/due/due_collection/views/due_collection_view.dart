import 'package:flutter/material.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:searchfield/searchfield.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/helpers/number_formatter.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/due_list/due_list_model.dart' as dlm;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_dropdown_search_item.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../../../../../widgets/success_dialog.dart';
import '../../model/due_model.dart' as dd;
import '../controllers/due_collection_controller.dart';

part '../widgets/_invoice_selector_dialog.dart';

class DueCollectionView extends StatelessWidget {
  const DueCollectionView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<DueCollectionController>(
      init: DueCollectionController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(title: Text(LangKeys.dueCollection.tr)),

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
                      child: Text(LangKeys.cancel.tr),
                    ),
                  ),
                  RSizedBox.horizontal(20),
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        if (controller.formKey.currentState!.validate()) {
                          controller.handleDueCollect(
                            statusWidget: StatusDialog(
                              message: LangKeys.dueCollectionSuccessful.tr,
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Get.back(closeOverlays: true),
                                  style: AcnooButtonStyle.kPrimaryTextButton,
                                  child: Text(LangKeys.goBack.tr),
                                ),
                              ],
                            ),
                            loadingWidget: AcnooLoadingWidget(),
                          );
                        }
                      },
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text(LangKeys.save.tr),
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
                                                hintText: LangKeys.invoice.tr,
                                                labelText: LangKeys.invoice.tr,
                                              ),
                                              child: Text(
                                                (controller
                                                        .dueInvoice
                                                        .firstOrNull
                                                        ?.invoiceNumber
                                                        ?.split('--')
                                                        .join('') ??
                                                    LangKeys.partyDue.tr),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            )
                                          : InkWell(
                                              onTap: () {
                                                if (controller
                                                        .selectedParty.value ==
                                                    null) {
                                                  return showScaffoldToast(
                                                    context: context,
                                                    message:
                                                        'Please select a party first',
                                                  );
                                                }
                                                _handleSelectingInvoice(
                                                  context,
                                                  controller,
                                                );
                                              },
                                              child:
                                                  FormField<List<dd.DueData?>>(
                                                key: controller.invoiceState,
                                                initialValue:
                                                    controller.dueInvoice,
                                                autovalidateMode:
                                                    AutovalidateMode
                                                        .onUserInteraction,
                                                validator: (value) {
                                                  if (value == null ||
                                                      value.isEmpty) {
                                                    return 'Select Invoice';
                                                  }
                                                  return null;
                                                },
                                                builder: (field) {
                                                  return InputDecorator(
                                                    decoration: InputDecoration(
                                                      hintText:
                                                          LangKeys.invoice.tr,
                                                      labelText: LangKeys
                                                          .selectInvoice.tr,
                                                      suffixIcon:
                                                          AcnooDropdownStyle
                                                              .iconStyle.icon,
                                                      errorText:
                                                          field.errorText,
                                                    ),
                                                    child: Text(
                                                      controller
                                                          .dueInvoice.length
                                                          .toString(),
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  );
                                                },
                                              ),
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
                                          labelText: LangKeys.date.tr,
                                          hintText: LangKeys.selectDate.tr,
                                          suffixIconConstraints: BoxConstraints(
                                              minWidth: 16 * 1.5),
                                        ),
                                        onTap: () => showDatePicker(
                                          context: context,
                                          initialDate: DateTime.now(),
                                          firstDate: DateTime.now().subtract(
                                            const Duration(days: 365),
                                          ),
                                          lastDate: DateTime(2035, 12, 31),
                                        ).then(
                                          (value) => value == null
                                              ? null
                                              : controller.dateController.text =
                                                  DateFormat('dd MMM yyyy')
                                                      .format(value),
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
                                          labelText: LangKeys.time.tr,
                                          hintText: LangKeys.enterTime.tr,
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
                                          (value) => value == null
                                              ? null
                                              : controller.timeController.text =
                                                  value.format(context),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                RSizedBox.vertical(20),

                                Column(
                                  children: [
                                    //Party Balance
                                    Align(
                                      alignment: Alignment.topRight,
                                      child: ObxValue(
                                        (party) => Text.rich(
                                          TextSpan(
                                            text:
                                                '${LangKeys.partyBalance.tr}:  ',
                                            children: [
                                              TextSpan(
                                                text:
                                                    '${AcnooUtils.businessCurrency}${(controller.selectedParty.value?.balance?.abs() ?? 0).addCommaSeparator}',
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  color: switch (controller
                                                      .selectedParty
                                                      .value
                                                      ?.balanceInfo
                                                      ?.openingBalanceType) {
                                                    "Advance" =>
                                                      AcnooAppColors.k09,
                                                    "Due" => AcnooAppColors.k05,
                                                    _ => AcnooAppColors.k05
                                                  },
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              )
                                            ],
                                          ),
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            color: AcnooAppColors.k03,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        controller.selectedParty,
                                      ),
                                    ),
                                    RSizedBox(height: 6),

                                    //Party List
                                    ObxValue(
                                      (customerList) =>
                                          SearchField<dlm.DueParty>(
                                        controller:
                                            controller.partyListController,
                                        inputType: TextInputType.name,
                                        searchInputDecoration: InputDecoration(
                                          labelText: '${LangKeys.parties.tr}*',
                                          hintText: LangKeys.selectParties.tr,
                                        ),
                                        enabled: !controller.singleCollect,
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return LangKeys
                                                .pleaseSelectAParty.tr;
                                          }
                                          return null;
                                        },
                                        maxSuggestionsInViewPort: 4,
                                        scrollbarAlwaysVisible: false,
                                        offset: Offset(0, kToolbarHeight),
                                        itemHeight: (57),
                                        emptyWidget: Padding(
                                          padding: REdgeInsets.symmetric(
                                              horizontal: 16, vertical: 10),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                LangKeys.partyNotFound.tr,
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
                                                    LangKeys.addNew.tr,
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      fontSize: 15.sp,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: AcnooAppColors
                                                          .kPrimary,
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                        suggestions: [
                                          // First Item
                                          AcnooDropdownSearchItem.firstItem<
                                              dlm.DueParty>(
                                            title:
                                                LangKeys.showingSaveParties.tr,
                                            subTitle: LangKeys.addNew.tr,
                                            onTap: () async {
                                              FocusScope.of(context).unfocus();
                                              await Get.toNamed(
                                                '/parties-list',
                                              )?.then((value) =>
                                                  controller.update());
                                            },
                                          ),

                                          //Parties List
                                          ...controller.customerList
                                              .map(
                                                (dueParty) =>
                                                    AcnooDropdownSearchItem
                                                        .otherItems<
                                                            dlm.DueParty>(
                                                  searchKey:
                                                      dueParty.name ?? '',
                                                  leadingTitle: Text(
                                                    dueParty.name ?? '',
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Color(0xff1A1A1A),
                                                    ),
                                                  ),
                                                  leadingSubtitle: Text(
                                                    dueParty.phone ?? '',
                                                  ),
                                                  tralingTitle: Text(
                                                    LangKeys.balance.tr,
                                                  ),
                                                  tralingSubtitle: Text(
                                                    "${AcnooUtils.businessCurrency}${(dueParty.balance ?? 0).abs()}",
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      fontSize: 14,
                                                      color: switch (dueParty
                                                          .balanceInfo
                                                          ?.openingBalanceType) {
                                                        "Advance" =>
                                                          AcnooAppColors.k09,
                                                        "Due" =>
                                                          AcnooAppColors.k05,
                                                        _ => AcnooAppColors.k05
                                                      },
                                                    ),
                                                  ),
                                                  item: dueParty,
                                                ),
                                              )
                                              .toList(),
                                        ],
                                        onSearchTextChanged: (query) {
                                          controller.selectedParty.value = null;
                                          controller.dueInvoice.clear();
                                          controller.partyDueData.clear();
                                          controller.searchKey(query);

                                          return controller.customerList
                                              .map(
                                                (party) =>
                                                    AcnooDropdownSearchItem
                                                        .otherItems<
                                                            dlm.DueParty>(
                                                  searchKey: party.name!,
                                                  leadingTitle: Text(
                                                    party.name ?? '',
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: Color(0xff1A1A1A),
                                                    ),
                                                  ),
                                                  leadingSubtitle: Text(
                                                    party.phone ?? '',
                                                  ),
                                                  tralingTitle: Text(
                                                    LangKeys.balance.tr,
                                                  ),
                                                  tralingSubtitle: Text(
                                                    "${AcnooUtils.businessCurrency}${(party.balance ?? 0).abs()}",
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      fontSize: 14,
                                                      color: switch (party
                                                          .balanceInfo
                                                          ?.openingBalanceType) {
                                                        "Advance" =>
                                                          AcnooAppColors.k09,
                                                        "Due" =>
                                                          AcnooAppColors.k05,
                                                        _ => AcnooAppColors.k05
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              )
                                              .toList();
                                        },
                                        onSuggestionTap: (selected) {
                                          controller.dueInvoice.clear();
                                          controller.remainingDue.value = 0;
                                          FocusScope.of(context).unfocus();
                                          controller
                                              .selectedParty(selected.item);
                                          controller.getPartyDue(selected.item);

                                          // if (selected
                                          //         .item?.balance?.isNegative ??
                                          //     true) {
                                          //   controller.invoiceDueAmount(
                                          //     selected.item?.balance?.abs(),
                                          //   );
                                          // } else {
                                          controller.invoiceDueAmount(0);
                                          // }
                                        },
                                      ),
                                      controller.customerList,
                                    ),
                                    RSizedBox(height: 20),
                                  ],
                                ),

                                /*
                                // RSizedBox(height: 20),
                                //Reference Optional
                                TextFormField(
                                  decoration: InputDecoration(
                                    labelText: 'Reference (Optional)',
                                    hintText: 'Enter Reference',
                                  ),
                                ),
                                RSizedBox.vertical(20),
                                */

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
                                            (controller.selectedParty.value !=
                                                        null &&
                                                    (controller.dueInvoice
                                                                .length ==
                                                            1 &&
                                                        controller.dueInvoice
                                                                .first ==
                                                            null))
                                                ? LangKeys.partyDue.tr
                                                : LangKeys.invoiceDue.tr,
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 16.spMax,
                                              color: AcnooAppColors.k02,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Obx(
                                            () {
                                              return Text(
                                                '${AcnooUtils.businessCurrency}${controller.invoiceDueAmount.value.addCommaSeparator}',
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 16.spMax,
                                                  color: AcnooAppColors.k09,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              );
                                            },
                                          ),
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
                                          Row(
                                            children: [
                                              // Received Checkbox
                                              RSizedBox(
                                                height: 16,
                                                width: 16,
                                                child: ObxValue(
                                                  (isReceived) {
                                                    final _isMultiDue =
                                                        controller.dueInvoice
                                                                .length >
                                                            1;
                                                    return Checkbox(
                                                      activeColor: _isMultiDue
                                                          ? AcnooAppColors.k03
                                                          : null,
                                                      value: _isMultiDue
                                                          ? true
                                                          : isReceived.value,
                                                      onChanged: (value) {
                                                        if (!_isMultiDue) {
                                                          isReceived(value);
                                                          controller
                                                              .paidAmountController
                                                              .text = (isReceived
                                                                      .value
                                                                  ? controller
                                                                      .invoiceDueAmount
                                                                      .value
                                                                  : 0)
                                                              .addCommaSeparator;
                                                        }
                                                      },
                                                      visualDensity:
                                                          const VisualDensity(
                                                        horizontal: -4,
                                                        vertical: -4,
                                                      ),
                                                    );
                                                  },
                                                  controller.isReceived,
                                                ),
                                              ).marginOnly(right: 8.w),
                                              Text(
                                                LangKeys.received.tr,
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 16.spMax,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                          RSizedBox(
                                            width: 178,
                                            child: TextFormField(
                                              readOnly:
                                                  controller.dueInvoice.length >
                                                      1,
                                              controller: controller
                                                  .paidAmountController,
                                              keyboardType:
                                                  TextInputType.number,
                                              textAlign: TextAlign.end,
                                              inputFormatters: [
                                                AcnooInputNumberFormatter
                                                    .commaSeparator
                                              ],
                                              decoration: AcnooInputDecoration
                                                  .kUnstyledTextField
                                                  .copyWith(
                                                hintText: 'Ex. 1000',
                                              ),
                                              onChanged: (value) => controller
                                                  .handleDueCalculation(
                                                value.removeComma,
                                              ),
                                              validator: (value) {
                                                if (value == null ||
                                                    value.isEmpty) {
                                                  return LangKeys
                                                      .pleaseEnterAmount.tr;
                                                }
                                                final _inputValue =
                                                    num.tryParse(value
                                                            .removeComma) ??
                                                        0;
                                                if (_inputValue <= 0) {
                                                  return "Must be greater than 0";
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
                                            LangKeys.totalDue.tr,
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 16.spMax,
                                              color: AcnooAppColors.k09,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Obx(() => Text(
                                                '${AcnooUtils.businessCurrency}${AcnooUtils.numberFormatter(inputNumber: controller.remainingDue.value)}',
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
                                      LangKeys.paymentType.tr,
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
                                        (element) => !(["Loan", "Due"]
                                            .contains(element.name)),
                                      )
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
                                  hint: Text(LangKeys.selectBank.tr),
                                  decoration: InputDecoration(
                                    labelText: LangKeys.bankAccount.tr,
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
                                      title: LangKeys.selectBank.tr,
                                      actionTitle: '+ ${LangKeys.addNew.tr}',
                                      onTap: () async {
                                        controller.selectedMobileBank = null;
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
                                            child:
                                                Text(mobileBank.name ?? 'N/A'),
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
                                      return LangKeys.pleaseSelectBank;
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
                                    labelText: LangKeys.transactionId.tr,
                                    hintText: LangKeys.enterTransactionId.tr,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return LangKeys
                                          .pleaseEnterTransactionId.tr;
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
                                  hint: Text(LangKeys.selectBank.tr),
                                  decoration: InputDecoration(
                                    labelText: LangKeys.bankAccount.tr,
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
                                      title: LangKeys.selectBank.tr,
                                      actionTitle: '+ ${LangKeys.addNew.tr}',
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
                                            child:
                                                Text(mobileBank.name ?? 'N/A'),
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
                                      return LangKeys.pleaseSelectBank.tr;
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
                                    labelText: LangKeys.transactionId.tr,
                                    hintText: LangKeys.enterTransactionId.tr,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return LangKeys
                                          .pleaseEnterTransactionId.tr;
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
                                controller:
                                    controller.bankTransactionIDController,
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                  labelText: LangKeys.chequeNumber.tr,
                                  hintText: LangKeys.enterChequeNumber.tr,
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
                                        labelText: LangKeys.description.tr,
                                        hintText: LangKeys.addNote.tr,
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

  Future<void> _handleSelectingInvoice(
    BuildContext context,
    DueCollectionController controller,
  ) async {
    final _result = await showDialog(
      context: context,
      builder: (popupContext) => __InvoiceSelectorDialog(
        dueList: controller.partyDueData,
        selectedList: controller.dueInvoice,
        onSave: (selectedList) {
          controller.paidAmountController.clear();
          controller.dueInvoice(selectedList);
          if (selectedList.length > 1) {
            controller.paidAmountController.text =
                controller.invoiceDueAmount.value.addCommaSeparator;
          }
          controller.handleDueCalculation(
            controller.paidAmountController.text.removeComma,
          );
        },
      ),
    );
    print(_result);
    controller.update();
    return;
  }
}
