import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:searchfield/searchfield.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../data/business/parties/parties_model.dart';
import '../controllers/add_sales_controller.dart';
import '../widgets/add_sales_drawer_settings.dart';
import '../widgets/custom_toggle.dart';

class AddSalesView extends StatelessWidget {
  const AddSalesView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddSalesController>(
      init: AddSalesController(),
      builder: (controller) => Scaffold(
        key: controller.scaffoldKey,
        appBar: AppBar(
          title: Text('Add Sales'),
          actions: [
            Visibility(
              visible: !controller.isLoading.value,
              child: Padding(
                padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(
                  children: [
                    AcnooCustomToggle(
                      values: ['Credit', 'Cash'],
                      onValueChanged: (value) {
                        controller.selectedMode.value = value;
                        controller.update();
                      },
                    ),
                    RSizedBox(width: 16),
                    InkResponse(
                      onTap: () =>
                          controller.scaffoldKey.currentState?.openEndDrawer(),
                      child: Icon(
                        IconlyLight.setting,
                        size: 24.spMax,
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),

        //Action Buttons
        bottomNavigationBar: Visibility(
          visible: !controller.isLoading.value,
          child: Container(
            color: AcnooAppColors.kWhite,
            padding: REdgeInsets.symmetric(horizontal: 24, vertical: 16),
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
                    onPressed: () {},
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text('Save'),
                  ),
                ),
              ],
            ),
          ),
        ),

        endDrawer: AddSalesSettingsDrawer(controller: controller),

        body: AcnooScaffoldContainer(
          child: controller.isLoading.value
              ? Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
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
                                      .drawerSettings['Transaction Header']![
                                          'Date']!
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
                                            .drawerSettings[
                                                'Transaction Header']![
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
                                            .drawerSettings[
                                                'Transaction Header']![
                                                'Invoice No']!
                                            .value,
                                        child: RSizedBox(width: 20),
                                      ),

                                      //Date Field
                                      Visibility(
                                        visible: controller
                                            .drawerSettings[
                                                'Transaction Header']!['Date']!
                                            .value,
                                        child: Expanded(
                                          child: TextFormField(
                                            controller:
                                                controller.dateController,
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
                                              (selectedDate) => controller
                                                      .dateController.text =
                                                  DateFormat('dd/MM/yyyy')
                                                      .format(selectedDate!),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                        visible: controller
                                                .drawerSettings[
                                                    'Transaction Header']![
                                                    'Date']!
                                                .value &&
                                            controller
                                                .drawerSettings[
                                                    'Transaction Header']![
                                                    'Time on Transaction']!
                                                .value,
                                        child: RSizedBox(width: 20),
                                      ),

                                      //Time Field
                                      Visibility(
                                        visible: controller
                                            .drawerSettings[
                                                'Transaction Header']![
                                                'Time on Transaction']!
                                            .value,
                                        child: Expanded(
                                          child: TextFormField(
                                            controller:
                                                controller.timeController,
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
                                              (selectedTime) => controller
                                                      .timeController.text =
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
                                  Visibility(
                                    visible: controller.selectedMode != 'Cash',
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
                                          'Party Balance:  ',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            color: AcnooAppColors.k03,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),

                                        //TODO: Add Subtraction functionality
                                        Obx(() => Text(
                                              '\$${controller.selectedParty.value?.balance ?? 0}',
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                color: AcnooAppColors.k05,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ))
                                      ],
                                    ),
                                  ),
                                  RSizedBox(height: 6),

                                  //Party List
                                  controller.selectedMode.value == "Cash"
                                      ? TextFormField(
                                          decoration: InputDecoration(
                                            labelText:
                                                'Billing Name (Optional)',
                                            hintText: 'Enter Billing Name',
                                          ),
                                        )
                                      : SearchField<Party>(
                                          controller:
                                              controller.partyListController,
                                          searchInputDecoration:
                                              InputDecoration(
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
                                                  MainAxisAlignment
                                                      .spaceBetween,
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
                                            //First Item
                                            SearchFieldListItem(
                                              '',
                                              item: null,
                                              child: Padding(
                                                padding: REdgeInsets.symmetric(
                                                    horizontal: 16,
                                                    vertical: 10),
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
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color:
                                                            AcnooAppColors.k02,
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () => Get.toNamed(
                                                          '/sales-list'),
                                                      child: Row(
                                                        children: [
                                                          Icon(
                                                            Icons.add_circle,
                                                            color:
                                                                AcnooAppColors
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
                                                                  FontWeight
                                                                      .w500,
                                                              color:
                                                                  AcnooAppColors
                                                                      .kPrimary,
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
                                            ...controller
                                                .partiesRepo.partiesList
                                                .map(
                                                  (party) =>
                                                      SearchFieldListItem(
                                                    party.name!,
                                                    item: party,
                                                    child: Padding(
                                                      padding:
                                                          REdgeInsets.all(10),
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
                                                                  fontSize:
                                                                      14.sp,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  color: Color(
                                                                      0xff1A1A1A),
                                                                ),
                                                              ),
                                                              RSizedBox(
                                                                  height: 4),
                                                              Text(
                                                                party.phone ??
                                                                    '',
                                                                style: AcnooTextStyle
                                                                    .kSubtitleText
                                                                    .copyWith(
                                                                  fontSize:
                                                                      13.sp,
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
                                                                  fontSize:
                                                                      13.sp,
                                                                  color:
                                                                      AcnooAppColors
                                                                          .k03,
                                                                ),
                                                              ),
                                                              RSizedBox(
                                                                  height: 4),
                                                              Text(
                                                                "\$${party.balance}",
                                                                style: AcnooTextStyle
                                                                    .kSubtitleText
                                                                    .copyWith(
                                                                  fontSize:
                                                                      13.sp,
                                                                  color: (party.balance ??
                                                                              0) <
                                                                          1000
                                                                      ? AcnooAppColors
                                                                          .k05
                                                                      : AcnooAppColors
                                                                          .k09,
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
                                            controller
                                                .selectedParty(selected.item);
                                          },
                                        ),
                                  RSizedBox(height: 20),
                                ],
                              ),
                            ),

                            //Sales By
                            Visibility(
                              visible: controller
                                  .drawerSettings['Transaction Header']![
                                      'Sales By']!
                                  .value,
                              child: Column(
                                children: [
                                  DropdownButtonFormField2(
                                    decoration: InputDecoration(
                                      labelText: 'Sales By*',
                                      hintText: 'Select Seller',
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

                            // add a RSizedBox with the height of  height: ((124 + 16) * 3.5).h, to get back to previous design

                            //Item Added
                            Visibility(
                              visible: controller.selectedMode.value != 'Cash',
                              child: Column(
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
                                      titleBuilder: (animationValue,
                                              easeInValue,
                                              isExpanded,
                                              toggleFunction) =>
                                          //Tittle Widget
                                          InkWell(
                                        onTap: () =>
                                            toggleFunction(animated: true),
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
                                                style: AcnooTextStyle
                                                    .kSubtitleText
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
                                        itemBuilder: (context, index) =>
                                            Padding(
                                          padding: REdgeInsets.only(
                                            //TODO:Fix bottom padding dynamically later
                                            bottom: index == 19 ? 0 : 4,
                                          ),
                                          // child: AddedItemWidget(
                                          //   serialNo: index + 1,
                                          //   showItemName: controller
                                          //       .drawerSettings[
                                          //           'Items Section']![
                                          //           'Item Name']!
                                          //       .value,
                                          //   showItemPrice: controller
                                          //       .drawerSettings[
                                          //           'Items Section']![
                                          //           'Item Price']!
                                          //       .value,
                                          //   showItemQty: controller
                                          //       .drawerSettings[
                                          //           'Items Section']![
                                          //           'Quantity']!
                                          //       .value,
                                          //   showFreeQty: controller
                                          //       .drawerSettings[
                                          //           'Items Section']![
                                          //           'Free Items']!
                                          //       .value,
                                          //   showItemDiscount: controller
                                          //       .drawerSettings[
                                          //           'Items Section']![
                                          //           'Discount']!
                                          //       .value,
                                          //   showItemTax: controller
                                          //       .drawerSettings[
                                          //           'Items Section']!['Tax']!
                                          //       .value,
                                          // ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  RSizedBox(height: 12),
                                  //Subtotal Amount
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Total Disc: 0.0',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          color: AcnooAppColors.k03,
                                        ),
                                      ),
                                      Text(
                                        'Total Tax Amt:af0.0',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          color: AcnooAppColors.k03,
                                        ),
                                      ),
                                    ],
                                  ),
                                  RSizedBox(height: 12),

                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Total Qty: 20 pc’s',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                                color: AcnooAppColors.k03),
                                      ),
                                      Text(
                                        'Subtotal: \$4000',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                                color: AcnooAppColors.k03),
                                      ),
                                    ],
                                  ),
                                  RSizedBox(height: 16),

                                  //Add New Item Button
                                  GestureDetector(
                                    onTap: () async => await Get.toNamed(
                                            '/add-items',
                                            arguments: {
                                          "fromPurchase": false,
                                        })!
                                        .then(
                                      (value) {
                                        controller.update();
                                      },
                                    ),
                                    child: Container(
                                      padding:
                                          REdgeInsets.symmetric(vertical: 10),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: AcnooAppColors.kWhite,
                                        borderRadius: BorderRadius.circular(4),
                                        border: Border.all(
                                          color: AcnooAppColors.kPrimary,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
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
                                                'Taxes, Discount & Total']![
                                                'Tax']!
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
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),

                                        //Discount & Tax
                                        Container(
                                          padding: REdgeInsets.fromLTRB(
                                              10, 12, 10, 16),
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
                                                                  fontSize:
                                                                      14.spMax),
                                                        ),
                                                        Row(
                                                          children: [
                                                            AcnooDiscountChip(
                                                              height: 35,
                                                              chipColor:
                                                                  AcnooAppColors
                                                                      .k05,
                                                            ),
                                                            RSizedBox(
                                                                width: 10),
                                                            AcnooDiscountChip(
                                                              height: 35,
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
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      'Tax',
                                                      style: AcnooTextStyle
                                                          .kSubtitleText
                                                          .copyWith(
                                                              fontSize:
                                                                  14.spMax),
                                                    ),
                                                    Row(
                                                      children: [
                                                        //TODO:Fix this dropdown later
                                                        DropdownButtonHideUnderline(
                                                          child:
                                                              DropdownButton2(
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 12.sp,
                                                              color:
                                                                  AcnooAppColors
                                                                      .k03,
                                                            ),
                                                            customButton:
                                                                Container(
                                                              height: 30.h,
                                                              width: 84.w,
                                                              padding:
                                                                  REdgeInsets
                                                                      .symmetric(
                                                                horizontal: 4,
                                                              ),
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              decoration:
                                                                  ShapeDecoration(
                                                                shape:
                                                                    RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              6.r),
                                                                  side:
                                                                      BorderSide(
                                                                    color:
                                                                        AcnooAppColors
                                                                            .k03,
                                                                    width:
                                                                        1.5.w,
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
                                                                      fontSize:
                                                                          14.sp,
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
                                                            items:
                                                                List.generate(
                                                              5,
                                                              (index) =>
                                                                  DropdownMenuItem(
                                                                child: Text(
                                                                    'data $index'),
                                                                value: index,
                                                              ),
                                                            ),
                                                            onChanged:
                                                                (value) {},
                                                          ),
                                                        ),
                                                        RSizedBox(width: 10),
                                                        AcnooDiscountChip(
                                                          height: 35,
                                                          chipColor:
                                                              AcnooAppColors
                                                                  .k03,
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
                                    padding:
                                        REdgeInsets.fromLTRB(10, 12, 10, 16),
                                    color: AcnooAppColors.kbg2,
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Total Amount',
                                              style: AcnooTextStyle
                                                  .kSubtitleText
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
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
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
                                                    value: controller
                                                        .isReceived.value,
                                                    onChanged: (value) {
                                                      controller.isReceived
                                                          .value = value!;
                                                      controller.update();
                                                    },
                                                  ),
                                                ),
                                                RSizedBox(width: 12),
                                                Text(
                                                  'Received',
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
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
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                      color: Color(0xff1a1a1a)),
                                            ),
                                            Text(
                                              '\$2000.00',
                                              textAlign: TextAlign.end,
                                              style: AcnooTextStyle
                                                  .kSubtitleText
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
                                      Text(
                                          controller.selectedPaymentType.value),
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
                                      (e) => DropdownMenuItem(
                                          child: Text(e), value: e),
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Loan Amount',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      '\$4000.00',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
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
                                                height: 37,
                                                width: 102,
                                              ),
                                              RSizedBox(width: 12),
                                              AcnooDiscountChip(
                                                height: 37,
                                                width: 102,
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
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Text(
                                            '\$4400',
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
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
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
                                                      .copyWith(
                                                    fontSize: 12.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color: AcnooAppColors.k03,
                                                  ),
                                                ),
                                                RSizedBox(height: 8),
                                                AcnooDiscountChip(
                                                  height: 37,
                                                  width: 168,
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
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AcnooAppColors.k03,
                                              ),
                                            ),
                                            RSizedBox(height: 8),
                                            AcnooDiscountChip(
                                              height: 37,
                                              width: 168,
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
                                      bottom: BorderSide(
                                          color: AcnooAppColors.kLine),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          DropdownButton2(
                                            underline: SizedBox(),
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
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
                                            dropdownStyleData:
                                                DropdownStyleData(width: 110.w),
                                            value: controller
                                                .selectedinstallmentFrequency
                                                .value,
                                            items: controller
                                                .installmentFrequencies
                                                .map(
                                                  (e) => DropdownMenuItem(
                                                    child: Text(e),
                                                    value: e,
                                                  ),
                                                )
                                                .toList(),
                                            onChanged: (value) {
                                              controller
                                                  .selectedinstallmentFrequency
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
                                                            controller
                                                                .weekday.length
                                                        ? 0
                                                        : 8)
                                                    : (index + 1 ==
                                                            controller
                                                                .months.length
                                                        ? 0
                                                        : 8),
                                              ),
                                              child: Container(
                                                height: 42.h,
                                                width: 42.h,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color:
                                                      AcnooAppColors.kPrimary,
                                                ),
                                                child: Text(
                                                  controller.selectedinstallmentFrequency
                                                              .value ==
                                                          'Weekly'
                                                      ? "${controller.weekday.keys.toList()[index]}\n${controller.weekday.values.toList()[index]}"
                                                      : "${controller.months.keys.toList()[index]}\n${controller.months.values.toList()[index]}",
                                                  textAlign: TextAlign.center,
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
                                                      .copyWith(
                                                    fontFamily: 'Inter',
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w500,
                                                    color:
                                                        AcnooAppColors.kWhite,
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Installment Start Date',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                      AcnooDiscountChip(
                                        height: 37,
                                        width: 167,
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
                                          (value) => controller
                                                  .installmentStartDate.text =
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

                      //Mobile Banking
                      Visibility(
                        visible: controller.selectedPaymentType.value ==
                            'Mobile Banking ',
                        child: Padding(
                          padding: REdgeInsets.fromLTRB(24, 12, 24, 12),
                          child: TextFormField(
                            decoration: InputDecoration(
                              labelText: 'Transaction ID',
                              hintText: 'Enter Transaction ID',
                            ),
                          ),
                        ),
                      ),

                      //Bank
                      Visibility(
                        visible: controller.selectedPaymentType.value == 'Bank',
                        child: Padding(
                          padding: REdgeInsets.fromLTRB(24, 12, 24, 12),
                          child: TextFormField(
                            decoration: InputDecoration(
                              labelText: 'Bank Name',
                              hintText: 'Enter Bank Name',
                            ),
                          ),
                        ),
                      ),

                      //Cheque
                      Visibility(
                        visible:
                            controller.selectedPaymentType.value == 'Cheque',
                        child: Padding(
                          padding: REdgeInsets.fromLTRB(24, 12, 24, 12),
                          child: TextFormField(
                            decoration: InputDecoration(
                              labelText: 'Cheque No.',
                              hintText: 'Enter Cheque No.',
                            ),
                          ),
                        ),
                      ),

                      //Description & Image
                      Visibility(
                        visible: controller
                                .drawerSettings['Transaction Header']![
                                    'Description']!
                                .value ||
                            controller
                                .drawerSettings['Transaction Header']!['Image']!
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
                                    .drawerSettings['Transaction Header']![
                                        'Image']!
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
