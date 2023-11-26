import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:searchfield/searchfield.dart';
import 'package:unicons/unicons.dart';

import '../../../../data/business/parties/parties_model.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../sales/add_sales/widgets/added_item_widget.dart';
import '../controllers/return_controller.dart';

class ReturnView extends StatelessWidget {
  const ReturnView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReturnController>(
      builder: (controller) => GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              (controller.saleInvoice != null &&
                      controller.purchaseInvoice == null)
                  ? 'Sales Return'
                  : 'Purchase Return',
            ),
          ),

          //Action Buttons
          bottomNavigationBar: Visibility(
            // visible: !controller.isLoading.value,
            child: Container(
              color: AcnooAppColors.kWhite,
              padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      style: AcnooButtonStyle.kTertiaryButton,
                      child: Text('Cancel'),
                    ),
                  ),
                  RSizedBox(width: 20),
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        if (controller.formKey.currentState!.validate()) {
                          // if (controller.isEditMode) {
                          //   controller.handleEditingSales(
                          //     loadingWidget: Center(
                          //       child: LoadingAnimationWidget.inkDrop(
                          //         color: AcnooAppColors.kPrimary,
                          //         size: 50,
                          //       ),
                          //     ),
                          //     statusWidget: StatusDialog(
                          //       message: 'Sales Updated Successfully',
                          //       actions: [
                          //         TextButton(
                          //           onPressed: () => Get.close(2),
                          //           style: AcnooButtonStyle.kPrimaryTextButton,
                          //           child: Text('Go Back'),
                          //         ),
                          //       ],
                          //     ),
                          //   );
                          // } else {
                          //   controller.handleAddingSales(
                          //     loadingWidget: Center(
                          //       child: LoadingAnimationWidget.inkDrop(
                          //         color: AcnooAppColors.kPrimary,
                          //         size: 50,
                          //       ),
                          //     ),
                          //     statusWidget: StatusDialog(
                          //       message: 'Sales Added Successfully',
                          //       actions: [
                          //         TextButton(
                          //           onPressed: () => Get.close(2),
                          //           style: AcnooButtonStyle.kPrimaryTextButton,
                          //           child: Text('Go Back'),
                          //         ),
                          //       ],
                          //     ),
                          //   );
                          // }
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
            child: SingleChildScrollView(
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    Column(
                      children: [
                        //Invoice Header
                        Row(
                          children: [
                            //Invoice Field
                            Expanded(
                              child: TextFormField(
                                readOnly: true,
                                controller: controller.invoiceNoController,
                                decoration: InputDecoration(
                                  // contentPadding: REdgeInsets.fromLTRB(14, 12, 8, 12),
                                  labelText: 'Invoice No',
                                  hintText: 'Enter Invoice',
                                ),
                              ),
                            ),

                            const Gap(20),

                            //DateField
                            Expanded(
                              child: TextFormField(
                                controller: controller.dateController,
                                readOnly: true,
                                decoration: InputDecoration(
                                  labelText: 'Date',
                                  hintText: 'Enter Date',
                                  // suffixIcon: Icon(
                                  //   IconlyLight.calendar,
                                  //   size: 18.sp,
                                  // ),
                                  // suffixIconConstraints:
                                  //     BoxConstraints(minWidth: 16 * 1.5),
                                ),
                                onTap: () => showDatePicker(
                                  context: context,
                                  initialDate: DateTime.now(),
                                  firstDate: DateTime(2000),
                                  lastDate: DateTime(2030),
                                ).then(
                                  (selectedDate) =>
                                      controller.dateController.text =
                                          DateFormat('dd/MM/yyyy')
                                              .format(selectedDate!),
                                ),
                              ),
                            )
                          ],
                        ),
                        const Gap(20),
                        //Party Balance
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              'Party Balance:  ',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                color: AcnooAppColors.k03,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              '\$${controller.selectedParty.value?.balance?.abs() ?? 0}',
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                color: switch (controller.selectedParty.value
                                    ?.balanceInfo?.openingBalanceType) {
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
                          controller: controller.partyListController,
                          inputType: TextInputType.name,
                          searchInputDecoration: InputDecoration(
                            labelText: 'Parties*',
                            hintText: 'Select Parties',
                          ),
                          // enabled: !controller.isEditMode,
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Party not found',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w500,
                                    color: AcnooAppColors.k02,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.add_circle,
                                      color: AcnooAppColors.kPrimary,
                                      size: 20.sp,
                                    ),
                                    RSizedBox(width: 4),
                                    Text(
                                      'Add New',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AcnooAppColors.kPrimary,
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
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Showing saved Parties',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w500,
                                        color: AcnooAppColors.k02,
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () async {
                                        FocusScope.of(context).unfocus();
                                        controller.selectedParty(null);
                                        controller.partyListController.clear();
                                        await Get.toNamed('/parties-list')!
                                            .then((value) {
                                          // controller.getCustomerList();
                                          controller.update();
                                        });
                                      },
                                      child: Padding(
                                        padding:
                                            REdgeInsets.fromLTRB(8, 12, 0, 12),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.add_circle,
                                              color: AcnooAppColors.kPrimary,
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
                                                color: AcnooAppColors.kPrimary,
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
                            ...controller.customerList
                                .map(
                                  (party) => SearchFieldListItem(
                                    party.name!,
                                    item: party,
                                    child: Padding(
                                      padding:
                                          REdgeInsets.symmetric(horizontal: 10),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                party.name!,
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: Color(0xff1A1A1A),
                                                ),
                                              ),
                                              RSizedBox(height: 4),
                                              Text(
                                                party.phone ?? '',
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 13.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: AcnooAppColors.k03,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Text(
                                                'Balance',
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 13.sp,
                                                  color: AcnooAppColors.k03,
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
                                                      AcnooAppColors.k10,
                                                    "Due" => AcnooAppColors.k05,
                                                    _ => AcnooAppColors.k05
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
                            controller.selectedParty(selected.item);
                          },
                        ),
                        const Gap(24),

                        //Added Items
                        Column(
                          children: [
                            Container(
                                // padding: REdgeInsets.symmetric(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color: AcnooAppColors.kLine,
                                  ),
                                ),
                                child: ExpansionWidget(
                                  initiallyExpanded: true,
                                  titleBuilder: (animationValue, easeInValue,
                                          isExpanded, toggleFunction) =>

                                      //Expansion Header
                                      InkWell(
                                    onTap: () => toggleFunction(animated: true),
                                    child: Container(
                                      padding: REdgeInsets.symmetric(
                                          horizontal: 12, vertical: 10),
                                      margin: REdgeInsets.all(6),
                                      decoration: ShapeDecoration(
                                        color: Color(0xffEEF3FF),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(isExpanded
                                              ? UniconsLine.angle_up
                                              : UniconsLine.angle_down),
                                          SizedBox(width: 16.w),
                                          Text(
                                            'Item Added',
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  content: ObxValue(
                                    (addedItems) => ListView.builder(
                                        shrinkWrap: true,
                                        primary: false,
                                        addAutomaticKeepAlives: false,
                                        itemCount: controller.addedItems.length,
                                        itemBuilder: (context, index) {
                                          final item = addedItems[index];

                                          return Padding(
                                            padding: REdgeInsets.only(
                                                top: index == 0 ? 12 : 0,
                                                bottom: 10),
                                            child: AddedItemWidget(
                                              serialNo: index + 1,
                                              productName: item.productName,
                                              salePrice:
                                                  int.parse(item.salePrice),
                                              selectedQty:
                                                  int.parse(item.quantity),
                                              productUnit: item.unit?.name,
                                              freeQty:
                                                  int.parse(item.freeQuantity),
                                              discount:
                                                  item.discountInPercent ?? 0,
                                              prefixIcon: Icon(
                                                Icons.remove,
                                                color:
                                                    int.parse(item.quantity) <=
                                                            0
                                                        ? Colors.grey[400]
                                                        : Colors.white,
                                              ),
                                              suffixIcon: Icon(
                                                Icons.add,
                                                color: Colors.white,
                                              ),
                                              returnQty:
                                                  int.parse(item.quantity),
                                              onSuffixTap: (value) {
                                                FocusScope.of(context)
                                                    .unfocus();
                                                addedItems[index].quantity =
                                                    value.toString();
                                                controller.update();
                                              },
                                              onPrefixTap: (value) {
                                                FocusScope.of(context)
                                                    .unfocus();
                                                addedItems[index].quantity =
                                                    value.toString();
                                                controller.update();
                                              },
                                              onReturnChange: (value) {
                                                item.quantity =
                                                    value.toString();
                                                print(value);
                                              },
                                              showItemName: true,
                                              showItemPrice: true,
                                              showItemQty: true,
                                              showFreeQty: false,
                                              showItemDiscount: true,
                                              showItemTax: true,
                                              fromReturn: true,
                                            ),
                                          );
                                        }),
                                    controller.addedItems,
                                  ),
                                )),
                            RSizedBox(height: 12),
                            //Subtotal Amount

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text.rich(
                                  TextSpan(
                                    text: 'Total Qty: ',
                                    children: [
                                      TextSpan(
                                        text:
                                            '${controller.calculateTotalQty()}',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          color: AcnooAppColors.k02,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      color: AcnooAppColors.k03,
                                    ),
                                  ),
                                ),
                                Text.rich(
                                  TextSpan(
                                    text: 'Subtotal: ',
                                    children: [
                                      TextSpan(
                                        text: '\$${20}',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          color: AcnooAppColors.k02,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      )
                                    ],
                                  ),
                                  style: AcnooTextStyle.kSubtitleText
                                      .copyWith(color: AcnooAppColors.k03),
                                ),
                              ],
                            ),
                            RSizedBox(height: 16),
                          ],
                        ),
                        const Gap(20),

                        Container(
                          padding: REdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                              color: AcnooAppColors.kLine,
                              strokeAlign: BorderSide.strokeAlignOutside,
                            ),
                          ),
                          child: Column(
                            children: [
                              //Paid Amount
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Paid Amount',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      // fontSize: 16.spMax,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 178.w,
                                    child: InputDecorator(
                                      decoration: AcnooInputDecoration
                                          .kUnstyledTextField,
                                      child: Text(
                                        '\$${controller.paidAmount}',
                                        textAlign: TextAlign.end,
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              const Gap(16),

                              //Returned Amount
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      ObxValue(
                                          (isReceived) => SizedBox(
                                                width: 16,
                                                height: 16,
                                                child: Checkbox(
                                                  value: isReceived.value,
                                                  onChanged: isReceived,
                                                  visualDensity: VisualDensity(
                                                      horizontal: -4,
                                                      vertical: -4),
                                                ),
                                              ),
                                          false.obs),
                                      const Gap(6),
                                      Text(
                                        'Returned',
                                        style: AcnooTextStyle.kSubtitleText,
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    width: 178.w,
                                    child: TextFormField(
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontWeight: FontWeight.w500,
                                      ),
                                      textAlign: TextAlign.end,
                                      decoration: AcnooInputDecoration
                                          .kUnstyledTextField
                                          .copyWith(hintText: '\$0'),
                                      keyboardType: TextInputType.number,
                                      inputFormatters: <TextInputFormatter>[
                                        FilteringTextInputFormatter.allow(
                                          RegExp(r'^\d*\.?\d{0,2}'),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              const Gap(16),

                              //Due Balance
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Balance Due',
                                    style: AcnooTextStyle.kSubtitleText,
                                  ),
                                  Text(
                                    '\$${controller.dueBalance}',
                                    textAlign: TextAlign.end,
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ).paddingAll(20),

                    //Payment Option
                    Container(
                      padding: REdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        border: Border.symmetric(
                          horizontal: BorderSide(color: AcnooAppColors.kLine),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Payment By',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 14.spMax,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const Gap(20),
                              Icon(
                                IconlyBold.wallet,
                                size: 20.sp,
                                color: AcnooAppColors.kPrimary,
                              ),
                            ],
                          ),

                          //Payment Dropdown
                          ObxValue(
                            (selectedOption) => DropdownButton2(
                              underline: SizedBox(),
                              dropdownStyleData: DropdownStyleData(width: 130),
                              customButton: Container(
                                margin: REdgeInsets.symmetric(vertical: 10),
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
                                    Text(selectedOption.value),
                                    RSizedBox(width: 6),
                                    Icon(
                                      UniconsLine.angle_down,
                                      size: 16.sp,
                                      color: AcnooAppColors.k03,
                                    ),
                                  ],
                                ),
                              ),
                              items: [
                                DropdownMenuItem(
                                  child: Text('Cash'),
                                  value: 'Cash',
                                ),
                                DropdownMenuItem(
                                  child: Text('Wallet'),
                                  value: 'Wallet',
                                ),
                                DropdownMenuItem(
                                  child: Text('Due-Cash'),
                                  value: 'Due-Cash',
                                ),
                                DropdownMenuItem(
                                  child: Text('Due-Wallet'),
                                  value: 'Due-Wallet',
                                ),
                              ],
                              onChanged: (value) => selectedOption(value),
                            ),
                            controller.selectedPayment,
                          )
                        ],
                      ),
                    ),
                    const Gap(24),

                    Row(
                      children: [
                        //Description
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              labelText: 'Description',
                              hintText: 'Add Note',
                            ),
                            maxLines: 2,
                          ),
                        ),
                        const Gap(10),

                        //Image Picker
                        InkWell(
                          onTap: () => showDialog(
                            context: context,
                            builder: (context) => AcnooImagePickerPopup(
                                // galleryImage: () => controller.pickImage(false),
                                // cameraImage: () => controller.pickImage(true),
                                ),
                          ),
                          child: Container(
                            padding: REdgeInsets.all(22),
                            decoration: BoxDecoration(
                              // image: controller.image.value != null
                              //     ? DecorationImage(
                              //         fit: BoxFit.cover,
                              //         image: FileImage(
                              //           controller.image.value!,
                              //         ),
                              //       )
                              //     : null,
                              borderRadius: BorderRadius.circular(5),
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
                        )
                      ],
                    ).paddingSymmetric(horizontal: 20)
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
