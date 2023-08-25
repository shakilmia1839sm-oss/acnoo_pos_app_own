import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:searchfield/searchfield.dart';
import 'package:unicons/unicons.dart';

import '../../../../data/customer_demo.dart';
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/add_sales_controller.dart';
import '../widgets/added_item_widget.dart';
import '../widgets/custom_toggle.dart';
import '../widgets/party_list_dropdown_tile.dart';

class AddSalesView extends GetView<AddSalesController> {
  const AddSalesView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      appBar: AppBar(
        titleSpacing: 0,
        title: Text('Add Sales'),
        actions: [
          Padding(
            padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              children: [
                AcnooCustomToggle(
                  values: ['Credit', 'Cash'],

                  //TODO: Change view accordingly
                  onValueChanged: (value) {
                    controller.selectedMode.value = value;
                    controller.update();
                  },
                ),
                RSizedBox(width: 16),
                InkResponse(
                  onTap: () =>
                      controller.scaffoldKey.currentState?.openEndDrawer(),
                  child: Icon(IconlyBold.setting),
                )
              ],
            ),
          )
        ],
      ),

      //Action Buttons
      bottomNavigationBar: Container(
        color: AcnooAppColors.kWhite,
        padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () {},
                style: AcnooButtonStyle.kSecondaryButton.copyWith(
                  foregroundColor:
                      MaterialStateProperty.all(AcnooAppColors.k06),
                  backgroundColor: MaterialStateProperty.all(
                    AcnooAppColors.k06.withOpacity(0.1),
                  ),
                  shape: MaterialStateProperty.all(
                    RoundedRectangleBorder(
                      side: BorderSide(
                        color: AcnooAppColors.k06,
                        width: 1.25,
                      ),
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
                child: Text('Cancel'),
              ),
            ),
            RSizedBox(width: 20),
            Expanded(
              child: TextButton(
                onPressed: () {},
                style: AcnooButtonStyle.kPrimaryTextButton,
                child: Text('Save'),
              ),
            ),
          ],
        ),
      ),

      endDrawer: AddSalesSettingsDrawer(),

      body: AcnooScaffoldContainer(
        child: GetBuilder<AddSalesController>(
          init: AddSalesController(),
          builder: (controller) => SingleChildScrollView(
            padding: REdgeInsets.only(bottom: 24),
            child: Column(
              children: [
                Padding(
                  padding: REdgeInsets.all(24),
                  child: Column(
                    children: [
                      //Invoice - Date - Time
                      Visibility(
                        visible: controller
                                .drawerSettings['Transaction Header']![
                                    'Invoice No']!
                                .value ||
                            controller
                                .drawerSettings['Transaction Header']!['Date']!
                                .value ||
                            controller
                                .drawerSettings['Transaction Header']![
                                    'Time on Transaction']!
                                .value,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                //Invoice Field
                                Visibility(
                                  visible: controller
                                      .drawerSettings['Transaction Header']![
                                          'Invoice No']!
                                      .value,
                                  child: Expanded(
                                    child: TextFormField(
                                      decoration: InputDecoration(
                                        // contentPadding: REdgeInsets.fromLTRB(14, 12, 8, 12),
                                        labelText: 'Invoice No',
                                        hintText: 'Enter Invoice',
                                      ),
                                    ),
                                  ),
                                ),
                                Visibility(
                                  visible: controller
                                      .drawerSettings['Transaction Header']![
                                          'Invoice No']!
                                      .value,
                                  child: RSizedBox(width: 20),
                                ),

                                //Date Field
                                Visibility(
                                  visible: controller
                                      .drawerSettings['Transaction Header']![
                                          'Date']!
                                      .value,
                                  child: Expanded(
                                    child: TextFormField(
                                      controller: controller.dateController,
                                      readOnly: true,
                                      decoration: InputDecoration(
                                        labelText: 'Date',
                                        hintText: 'Enter Date',
                                        suffixIcon: Icon(
                                          IconlyLight.calendar,
                                          size: 18.sp,
                                        ),
                                        suffixIconConstraints:
                                            BoxConstraints(minWidth: 16 * 1.5),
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
                                  ),
                                ),
                                Visibility(
                                  visible: controller
                                      .drawerSettings['Transaction Header']![
                                          'Date']!
                                      .value,
                                  child: RSizedBox(width: 20),
                                ),

                                //Time Field
                                Visibility(
                                  visible: controller
                                      .drawerSettings['Transaction Header']![
                                          'Time on Transaction']!
                                      .value,
                                  child: Expanded(
                                    child: TextFormField(
                                      controller: controller.timeController,
                                      readOnly: true,
                                      decoration: InputDecoration(
                                        labelText: 'Time',
                                        hintText: 'Enter Time',
                                        suffixIcon: Icon(
                                          MdiIcons.clockOutline,
                                          size: 18.sp,
                                        ),
                                        suffixIconConstraints:
                                            BoxConstraints(minWidth: 16 * 1.5),
                                      ),
                                      onTap: () => showTimePicker(
                                        context: context,
                                        initialTime: TimeOfDay.now(),
                                      ).then(
                                        (selectedTime) =>
                                            controller.timeController.text =
                                                selectedTime!.format(context),
                                      ),
                                    ),
                                  ),
                                )
                              ],
                            ),
                            RSizedBox(height: 16),
                          ],
                        ),
                      ),

                      //Party Due
                      Visibility(
                        visible: controller
                            .drawerSettings['Transaction Header']![
                                'Parties name of billing']!
                            .value,
                        child: Column(
                          children: [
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

                                //TODO: Add Subtraction functionality
                                Text(
                                  '\$500',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    color: AcnooAppColors.k05,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            RSizedBox(height: 6),

                            //Party List
                            SearchField<AcnooDemoCustomer>(
                              controller: controller.partyListController,
                              searchInputDecoration: InputDecoration(
                                labelText: 'Parties*',
                                hintText: 'Select Parties',
                              ),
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
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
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
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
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
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 15.sp,
                                            fontWeight: FontWeight.w500,
                                            color: AcnooAppColors.k02,
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () =>
                                              Get.toNamed('/sales-list'),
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
                                                  color:
                                                      AcnooAppColors.kPrimary,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),

                                //Parties List
                                ...controller.customerList
                                    .map(
                                      (customer) => SearchFieldListItem<
                                          AcnooDemoCustomer>(
                                        customer.fullName,
                                        item: customer,
                                        child: PartiesListDropdownTile(
                                          fullName: customer.fullName,
                                          balance: customer.balance,
                                          phoneNumber: customer.phoneNumber,
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ],
                              onSuggestionTap: (selected) {
                                if (selected.item != null) {
                                  controller.selectedCustomer.value =
                                      selected.item!;
                                }
                              },
                            ),
                            RSizedBox(height: 20),
                          ],
                        ),
                      ),

                      //Sales By
                      Visibility(
                        visible: controller
                            .drawerSettings['Transaction Header']!['Sales By']!
                            .value,
                        child: Column(
                          children: [
                            DropdownButtonFormField2(
                              decoration: InputDecoration(
                                labelText: 'Sales By*',
                                hintText: 'Select Parties',
                              ),
                              style: AcnooTextStyle.kSubtitleText
                                  .copyWith(color: AcnooAppColors.k02),
                              iconStyleData: IconStyleData(
                                  icon: Icon(UniconsLine.angle_down)),
                              dropdownStyleData: DropdownStyleData(
                                width: 366.w,
                                maxHeight: 300.h,
                              ),
                              items: controller.sellerNames
                                  .map(
                                    (e) => DropdownMenuItem(
                                      child: Text(e),
                                      value: e,
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) {},
                            ),
                            RSizedBox(height: 20),
                          ],
                        ),
                      ),

                      //TODO:Scrolling Behavior Changed as per suggestion {24/08/2023 3:43 PM}

                      // add a RSizedBox with the height of  height: ((124 + 16) * 3.5).h, to get back to previous design

                      //Item Added
                      Visibility(
                        visible: controller.selectedMode.value != 'Cash',
                        child: Column(
                          children: [
                            Container(
                              padding: REdgeInsets.symmetric(
                                  horizontal: 6, vertical: 6),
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
                                    //Tittle Widget
                                    InkWell(
                                  onTap: () => toggleFunction(animated: true),
                                  child: Container(
                                    padding: REdgeInsets.symmetric(
                                        horizontal: 12, vertical: 10),
                                    decoration: ShapeDecoration(
                                      color: Color(0xffEEF3FF),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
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
                                content: ListView.builder(
                                  physics: NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: 20,
                                  itemBuilder: (context, index) => Padding(
                                    padding: REdgeInsets.only(
                                      top: index == 0 ? 12 : 0,
                                      //TODO:Fix bottom padding dynamically later
                                      bottom: index == 19 ? 0 : 10,
                                    ),
                                    child: AddedItemWidget(
                                      serialNo: index + 1,
                                      showItemName: controller
                                          .drawerSettings['Items Section']![
                                              'Item Name']!
                                          .value,
                                      showItemPrice: controller
                                          .drawerSettings['Items Section']![
                                              'Item Price']!
                                          .value,
                                      showItemQty: controller
                                          .drawerSettings['Items Section']![
                                              'Quantity']!
                                          .value,
                                      showItemDiscount: controller
                                          .drawerSettings['Items Section']![
                                              'Discount']!
                                          .value,
                                      showItemTax: controller
                                          .drawerSettings['Items Section']![
                                              'Tax']!
                                          .value,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            RSizedBox(height: 12),
                            //Subtotal Amount
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Disc: 0.0',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    color: AcnooAppColors.k03,
                                  ),
                                ),
                                Text(
                                  'Total Tax Amt:af0.0',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    color: AcnooAppColors.k03,
                                  ),
                                ),
                              ],
                            ),
                            RSizedBox(height: 12),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Qty: 20 pc’s',
                                  style: AcnooTextStyle.kSubtitleText
                                      .copyWith(color: AcnooAppColors.k03),
                                ),
                                Text(
                                  'Subtotal: \$4000',
                                  style: AcnooTextStyle.kSubtitleText
                                      .copyWith(color: AcnooAppColors.k03),
                                ),
                              ],
                            ),
                            RSizedBox(height: 16),

                            //Add New Item Button
                            InkWell(
                              onTap: () {},
                              child: Container(
                                padding: REdgeInsets.symmetric(vertical: 10),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: AcnooAppColors.kWhite,
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color: AcnooAppColors.kPrimary,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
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
                                ),
                              ),
                            ),
                            RSizedBox(height: 24),
                          ],
                        ),
                      ),

                      //Subtotal section
                      Container(
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: AcnooAppColors.kLine,
                            strokeAlign: BorderSide.strokeAlignOutside,
                          ),
                        ),
                        child: Column(
                          children: [
                            //Tax & Discount
                            Visibility(
                              visible: controller
                                      .drawerSettings[
                                          'Taxes, Discount & Total']![
                                          'Discount']!
                                      .value ||
                                  controller
                                      .drawerSettings[
                                          'Taxes, Discount & Total']!['Tax']!
                                      .value,
                              child: Column(
                                children: [
                                  //Title Section
                                  Container(
                                    padding: REdgeInsets.symmetric(
                                        horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: AcnooAppColors.kbg,
                                      borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(5),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Text(
                                          'Tax & Discount',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  //Discount & Tax
                                  Container(
                                    padding:
                                        REdgeInsets.fromLTRB(10, 12, 10, 16),
                                    color: AcnooAppColors.kWhite,
                                    child: Column(
                                      children: [
                                        //Discount
                                        Visibility(
                                          visible: controller
                                              .drawerSettings[
                                                  'Taxes, Discount & Total']![
                                                  'Discount']!
                                              .value,
                                          child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    'Discount',
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                            fontSize: 14.spMax),
                                                  ),
                                                  Row(
                                                    children: [
                                                      AcnooDiscountChip(
                                                        chipColor:
                                                            AcnooAppColors.k05,
                                                      ),
                                                      RSizedBox(width: 10),
                                                      AcnooDiscountChip(
                                                        chipUnit: '\$',
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              RSizedBox(height: 12),
                                            ],
                                          ),
                                        ),

                                        Visibility(
                                          visible: controller
                                              .drawerSettings[
                                                  'Taxes, Discount & Total']![
                                                  'Tax']!
                                              .value,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Tax',
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                        fontSize: 14.spMax),
                                              ),
                                              Row(
                                                children: [
                                                  //TODO:Fix this dropdown later
                                                  DropdownButtonHideUnderline(
                                                    child: DropdownButton2(
                                                      style: AcnooTextStyle
                                                          .kSubtitleText
                                                          .copyWith(
                                                        fontSize: 12.sp,
                                                        color:
                                                            AcnooAppColors.k03,
                                                      ),
                                                      customButton: Container(
                                                        height: 30.h,
                                                        width: 84.w,
                                                        padding: REdgeInsets
                                                            .symmetric(
                                                          horizontal: 4,
                                                        ),
                                                        alignment:
                                                            Alignment.center,
                                                        decoration:
                                                            ShapeDecoration(
                                                          shape:
                                                              RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        6.r),
                                                            side: BorderSide(
                                                              color:
                                                                  AcnooAppColors
                                                                      .k03,
                                                              width: 1.5.w,
                                                            ),
                                                          ),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Text(
                                                              'None',
                                                              style: AcnooTextStyle
                                                                  .kSubtitleText
                                                                  .copyWith(
                                                                fontSize: 14.sp,
                                                              ),
                                                            ),
                                                            Icon(
                                                              UniconsLine
                                                                  .angle_down,
                                                              color:
                                                                  AcnooAppColors
                                                                      .k03,
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                      items: List.generate(
                                                        5,
                                                        (index) =>
                                                            DropdownMenuItem(
                                                          child: Text(
                                                              'data $index'),
                                                          value: index,
                                                        ),
                                                      ),
                                                      onChanged: (value) {},
                                                    ),
                                                  ),
                                                  RSizedBox(width: 10),
                                                  AcnooDiscountChip(
                                                    chipColor:
                                                        AcnooAppColors.k03,
                                                    chipUnit: '\$',
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            //Paid Amount
                            Container(
                              padding: REdgeInsets.fromLTRB(10, 12, 10, 16),
                              color: AcnooAppColors.kbg2,
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Total Amount',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      RSizedBox(
                                        width: 178,
                                        child: InputDecorator(
                                          textAlign: TextAlign.end,
                                          decoration: AcnooInputDecoration
                                              .kUnstyledTextField,
                                          child: Text(
                                            '\$2000.00',
                                            textAlign: TextAlign.end,
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 14.spMax,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  RSizedBox(height: 16),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          RSizedBox(
                                            height: 16,
                                            width: 16,
                                            child: Checkbox(
                                              value:
                                                  controller.isReceived.value,
                                              onChanged: (value) {
                                                controller.isReceived.value =
                                                    value!;
                                                controller.update();
                                              },
                                            ),
                                          ),
                                          RSizedBox(width: 12),
                                          Text(
                                            'Received',
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              color: Color(0xff1A1A1A),
                                            ),
                                          ),
                                        ],
                                      ),
                                      RSizedBox(
                                        width: 178,
                                        child: TextFormField(
                                          textAlign: TextAlign.end,
                                          decoration: AcnooInputDecoration
                                              .kUnstyledTextField
                                              .copyWith(
                                            hintText: '\$0',
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  RSizedBox(height: 16),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Balance Due',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(color: Color(0xff1a1a1a)),
                                      ),
                                      Text(
                                        '\$2000.00',
                                        textAlign: TextAlign.end,
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontSize: 14.spMax,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                //Payment Type
                Container(
                  padding: REdgeInsets.symmetric(horizontal: 24),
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
                            'Payment Type',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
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
                      Obx(
                        () => DropdownButton2(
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
                                Text(controller.selectedPaymentType.value),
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
                          items: controller.paymentType
                              .map(
                                (e) =>
                                    DropdownMenuItem(child: Text(e), value: e),
                              )
                              .toList(),
                          onChanged: (value) {
                            controller.selectedPaymentType.value = value!;
                            controller.update();
                          },
                        ),
                      )
                    ],
                  ),
                ),
                RSizedBox(height: 12),

                //Loan Facilities
                Visibility(
                  visible: controller.selectedPaymentType.value == 'Loan',
                  child: Container(
                    margin: REdgeInsets.fromLTRB(24, 4, 24, 12),
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AcnooAppColors.kLine,
                        strokeAlign: BorderSide.strokeAlignOutside,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        //Loan Amount
                        Container(
                          color: AcnooAppColors.kbg,
                          padding: REdgeInsets.all(10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Loan Amount',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                '\$4000.00',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            ],
                          ),
                        ),

                        //Interest Rate
                        Visibility(
                          visible: controller
                              .drawerSettings['Loan']!['Interest']!.value,
                          child: Column(
                            children: [
                              Container(
                                margin: REdgeInsets.symmetric(
                                    horizontal: 10, vertical: 16),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Interest',
                                      style: AcnooTextStyle.kSubtitleText
                                          .copyWith(fontSize: 14.sp),
                                    ),
                                    Row(
                                      children: [
                                        AcnooDiscountChip(
                                          height: 37.h,
                                          width: 102.w,
                                        ),
                                        RSizedBox(width: 12),
                                        AcnooDiscountChip(
                                          height: 37.h,
                                          width: 102.w,
                                          chipUnit: '\$',
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              //Total Loan Amount
                              Container(
                                color: AcnooAppColors.kbg,
                                padding: REdgeInsets.symmetric(
                                    horizontal: 10, vertical: 14),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Total Loan Amount',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      '\$4400',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        //Installment
                        Visibility(
                          visible: controller
                                  .drawerSettings['Loan']![
                                      'Number of installment']!
                                  .value ||
                              controller
                                  .drawerSettings['Loan']![
                                      'Amount of Installment']!
                                  .value,
                          child: Container(
                            padding: REdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 15,
                            ),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: AcnooAppColors.kLine,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                //Number Of Installment
                                Visibility(
                                  visible: controller
                                      .drawerSettings['Loan']![
                                          'Number of installment']!
                                      .value,
                                  child: Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Number Of Installment',
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AcnooAppColors.k03,
                                            ),
                                          ),
                                          RSizedBox(height: 8),
                                          AcnooDiscountChip(
                                            height: 37.h,
                                            width: 168.w,
                                            chipUnit: 'No.',
                                          ),
                                        ],
                                      ),
                                      RSizedBox(width: 10)
                                    ],
                                  ),
                                ),

                                //Amount Of Installment
                                Visibility(
                                  visible: controller
                                      .drawerSettings['Loan']![
                                          'Amount of Installment']!
                                      .value,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Amount Of Installment',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.w500,
                                          color: AcnooAppColors.k03,
                                        ),
                                      ),
                                      RSizedBox(height: 8),
                                      AcnooDiscountChip(
                                        height: 37.h,
                                        width: 168.w,
                                        chipUnit: 'Amount',
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),

                        //Collection
                        Visibility(
                          visible: controller
                              .drawerSettings['Loan']!['Collect']!.value,
                          child: Container(
                            padding: REdgeInsets.fromLTRB(10, 20, 10, 16),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: AcnooAppColors.kLine),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Text(
                                    //   'Collect',
                                    //   style: AcnooTextStyle.kSubtitleText
                                    //       .copyWith(color: AcnooAppColors.k03),
                                    // ),
                                    Text(
                                      'Select collection days',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    DropdownButton2(
                                      underline: SizedBox(),
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 14.sp,
                                        color: AcnooAppColors.k02,
                                      ),
                                      customButton: Container(
                                        padding: REdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: AcnooAppColors.kLine,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(4),
                                        ),
                                        child: Row(
                                          children: [
                                            Obx(
                                              () => Text(
                                                controller
                                                    .selectedinstallmentFrequency
                                                    .value,
                                              ),
                                            ),
                                            Icon(
                                              UniconsLine.angle_down,
                                              size: 16.sp,
                                              color: AcnooAppColors.k03,
                                            ),
                                          ],
                                        ),
                                      ),
                                      dropdownStyleData: DropdownStyleData(
                                        width: 94.w,
                                        // offset: Offset(-(114 / 3), 0),
                                      ),
                                      value: controller
                                          .selectedinstallmentFrequency.value,
                                      items: controller.installmentFrequencies
                                          .map(
                                            (e) => DropdownMenuItem(
                                              child: Text(e),
                                              value: e,
                                            ),
                                          )
                                          .toList(),
                                      onChanged: (value) {
                                        controller.selectedinstallmentFrequency
                                            .value = value!;
                                        controller.update();
                                      },
                                    ),
                                  ],
                                ),
                                RSizedBox(height: 16),
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: List.generate(
                                      controller.selectedinstallmentFrequency
                                                  .value ==
                                              'Weekly'
                                          ? controller.weekday.length
                                          : controller.months.length,
                                      (index) => Padding(
                                        padding: REdgeInsets.only(
                                          top: 8,
                                          right: controller
                                                      .selectedinstallmentFrequency
                                                      .value ==
                                                  'Weekly'
                                              ? (index + 1 ==
                                                      controller.weekday.length
                                                  ? 0
                                                  : 8)
                                              : (index + 1 ==
                                                      controller.months.length
                                                  ? 0
                                                  : 8),
                                        ),
                                        child: Container(
                                          height: 42.h,
                                          width: 42.h,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: AcnooAppColors.kPrimary,
                                          ),
                                          child: Text(
                                            controller.selectedinstallmentFrequency
                                                        .value ==
                                                    'Weekly'
                                                ? "${controller.weekday.keys.toList()[index]}\n${controller.weekday.values.toList()[index]}"
                                                : "${controller.months.keys.toList()[index]}\n${controller.months.values.toList()[index]}",
                                            textAlign: TextAlign.center,
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontFamily: 'Inter',
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AcnooAppColors.kWhite,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        //Installment Date
                        Visibility(
                          visible: controller
                              .drawerSettings['Loan']![
                                  'Installment Start Date']!
                              .value,
                          child: Container(
                            padding: REdgeInsets.symmetric(
                                horizontal: 10, vertical: 14),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Installment Start Date',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 14.sp,
                                  ),
                                ),
                                AcnooDiscountChip(
                                  height: 37.h,
                                  width: 167.w,
                                  chipColor: Color(0xffE6E6E9),
                                  chipController:
                                      controller.installmentStartDate,
                                  readOnly: true,
                                  onTap: () => showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2030),
                                  ).then(
                                    (value) =>
                                        controller.installmentStartDate.text =
                                            DateFormat('dd MMM yyyy')
                                                .format(value!),
                                  ),
                                  prefixIcon: Icon(
                                    IconlyLight.calendar,
                                    color: AcnooAppColors.k03,
                                  ),
                                  hintText: 'Select Date',
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),

                //Description & Image
                Visibility(
                  visible: controller
                          .drawerSettings['Transaction Header']!['Description']!
                          .value ||
                      controller.drawerSettings['Transaction Header']!['Image']!
                          .value,
                  child: Padding(
                    padding: REdgeInsets.fromLTRB(24, 12, 24, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Visibility(
                          visible: controller
                              .drawerSettings['Transaction Header']![
                                  'Description']!
                              .value,
                          child: Expanded(
                            flex: 7,
                            child: RSizedBox(
                              height: 72,
                              child: TextFormField(
                                maxLines: 2,
                                decoration: InputDecoration(
                                    labelText: 'Description',
                                    hintText: 'Add note'),
                              ),
                            ),
                          ),
                        ),
                        Visibility(
                          visible: controller
                              .drawerSettings['Transaction Header']!['Image']!
                              .value,
                          child: Row(
                            children: [
                              RSizedBox(width: 10),
                              Container(
                                padding: REdgeInsets.all(22),
                                decoration: BoxDecoration(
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
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AddSalesSettingsDrawer extends GetView<AddSalesController> {
  const AddSalesSettingsDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            //Title
            Container(
              padding: REdgeInsets.fromLTRB(16, 24, 16, 16),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AcnooAppColors.kLine,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Settings',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax, fontWeight: FontWeight.w500),
                  ),
                  InkWell(
                    onTap: () => Get.close(1),
                    child: Icon(Icons.close),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: REdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Transaction Header
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Transaction Header',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller.drawerSettings['Transaction Header']!
                                    .entries.length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings['Transaction Header']!
                                      .keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings['Transaction Header']!
                                      .values
                                      .toList()[index],
                                  onChanged: (value) {
                                    controller
                                        .drawerSettings['Transaction Header']!
                                        .values
                                        .toList()[index]
                                        .value = value;
                                    controller.update();
                                  },
                                ),
                              )
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Item Section
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Items Section',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller.drawerSettings['Items Section']!
                                    .entries.length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings['Items Section']!.keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings['Items Section']!.values
                                      .toList()[index],
                                  onChanged: (value) {
                                    controller
                                        .drawerSettings['Items Section']!.values
                                        .toList()[index]
                                        .value = value;
                                    controller.update();
                                  },
                                ),
                              ),
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Taxes, Discount & Total
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Taxes, Discount & Total',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller
                                    .drawerSettings['Taxes, Discount & Total']!
                                    .entries
                                    .length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings[
                                          'Taxes, Discount & Total']!
                                      .keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings[
                                          'Taxes, Discount & Total']!
                                      .values
                                      .toList()[index],
                                  onChanged: (value) {
                                    controller
                                        .drawerSettings[
                                            'Taxes, Discount & Total']!
                                        .values
                                        .toList()[index]
                                        .value = value;
                                    controller.update();
                                  },
                                ),
                              ),
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Loan
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Loan',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller
                                    .drawerSettings['Loan']!.entries.length,
                                (index) => BuildToggleRow(
                                  title: controller.drawerSettings['Loan']!.keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings['Loan']!.values
                                      .toList()[index],
                                  onChanged: (value) {
                                    controller.drawerSettings['Loan']!.values
                                        .toList()[index]
                                        .value = value;
                                    controller.update();
                                  },
                                ),
                              ),
                            ],
                          ),
                          RSizedBox(height: 24),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BuildToggleRow extends StatelessWidget {
  const BuildToggleRow({
    Key? key,
    required this.title,
    required this.value,
    required this.onChanged,
  }) : super(key: key);
  final String title;
  final RxBool value;
  final Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: REdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AcnooAppColors.kLine),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AcnooTextStyle.kSubtitleText,
          ),
          Obx(
            () => AcnooSwitch.medium(
              value: value.value,
              onChanged: onChanged,
              inactiveThumbColor: AcnooAppColors.kWhite,
              inactiveTrackColor: Color(0xff9F9F9F),
            ),
          )
        ],
      ),
    );
  }
}
