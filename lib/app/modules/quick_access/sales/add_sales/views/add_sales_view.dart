import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/core/helpers/extensions.dart';
import 'package:electronics_pos/core/helpers/number_formatter.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:searchfield/searchfield.dart';
import 'package:unicons/unicons.dart';

import '../../../../../data/business/parties/parties_model.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_dropdown_search_item.dart';
import '../../../../../widgets/helper_widgets/loading_widget.dart';
import '../controllers/add_sales_controller.dart';
import '../widgets/add_sales_drawer_settings.dart';
import '../widgets/added_item_widget.dart';
import '../widgets/custom_toggle.dart';

class AddSalesView extends StatelessWidget {
  const AddSalesView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddSalesController>(
      init: AddSalesController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          key: controller.scaffoldKey,
          appBar: AppBar(
            title: Text(controller.isEditMode ? 'Edit Sales' : 'Add Sales'),
            actions: [
              Visibility(
                visible: !controller.isLoading.value,
                child: Padding(
                  padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    children: [
                      AcnooCustomToggle(
                        values: ['Credit', 'Cash'],
                        selectedValue: controller.selectedSalesMode.value,
                        onValueChanged: controller.handleSalesMode,
                      ),
                      const Gap(16),
                      InkResponse(
                        onTap: () => controller.scaffoldKey.currentState
                            ?.openEndDrawer(),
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
                          controller.isEditMode
                              ? controller.handleEditingSales(
                                  loadingWidget: Center(
                                    child: AcnooLoadingWidget(),
                                  ),
                                )
                              : controller.handleAddingSales(
                                  loadingWidget: Center(
                                    child: AcnooLoadingWidget(),
                                  ),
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

          endDrawer: AddSalesSettingsDrawer(controller: controller),

          body: AcnooScaffoldContainer(
            child: controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: REdgeInsets.only(bottom: 24),
                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        children: [
                          Padding(
                            padding: REdgeInsets.all(20),
                            child: Column(
                              children: [
                                //Invoice - Date - Time
                                Visibility(
                                  visible: controller
                                          .drawerSettings[
                                              'Transaction Header']![
                                              'Invoice No']!
                                          .value ||
                                      controller
                                          .drawerSettings[
                                              'Transaction Header']!['Date']!
                                          .value ||
                                      controller
                                          .drawerSettings[
                                              'Transaction Header']![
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
                                                readOnly: true,
                                                controller: controller
                                                    .invoiceNoController,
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
                                                    'Transaction Header']![
                                                    'Date']!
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
                                                          .format(
                                                              selectedDate!),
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
                                                      selectedTime!
                                                          .format(context),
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

                                //Party Details
                                Visibility(
                                  visible: controller
                                      .drawerSettings['Transaction Header']![
                                          'Parties name of billing']!
                                      .value,
                                  child: controller.selectedSalesMode == "Cash"
                                      ? Column(
                                          children: [
                                            TextFormField(
                                              controller: controller
                                                  .buyerNameController,
                                              decoration: InputDecoration(
                                                labelText: 'Buyer Name',
                                                hintText: 'Enter buyer\'s name',
                                              ),
                                              // validator: (value) {
                                              //   if (value == null ||
                                              //       value.isEmpty) {
                                              //     return "Please enter buyer's name";
                                              //   }
                                              //   return null;
                                              // },
                                            ),
                                            RSizedBox.vertical(20),
                                            TextFormField(
                                              controller: controller
                                                  .buyerPhoneController,
                                              keyboardType: TextInputType.phone,
                                              decoration: InputDecoration(
                                                labelText: 'Buyer Phone Number',
                                                hintText:
                                                    'Enter buyer\'s phone number',
                                              ),
                                              // validator: (value) {
                                              //   if (value == null ||
                                              //       value.isEmpty) {
                                              //     return "Please enter phone number";
                                              //   }
                                              //   return null;
                                              // },
                                            ),
                                          ],
                                        ).marginOnly(bottom: 20)
                                      : Column(
                                          children: [
                                            //Party Balance
                                            Align(
                                              alignment: Alignment.topRight,
                                              child: ObxValue(
                                                (party) => Text.rich(
                                                  TextSpan(
                                                    text: 'Party Balance:  ',
                                                    children: [
                                                      TextSpan(
                                                        text:
                                                            '\$${controller.selectedParty.value?.balance?.abs().addCommaSeparator ?? 0}',
                                                        style: AcnooTextStyle
                                                            .kSubtitleText
                                                            .copyWith(
                                                          color: switch (controller
                                                              .selectedParty
                                                              .value
                                                              ?.balanceInfo
                                                              ?.openingBalanceType) {
                                                            "Advance" =>
                                                              AcnooAppColors
                                                                  .k10,
                                                            "Due" =>
                                                              AcnooAppColors
                                                                  .k05,
                                                            _ =>
                                                              AcnooAppColors.k05
                                                          },
                                                          fontSize: 13,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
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
                                                  SearchField<Party>(
                                                controller: controller
                                                    .partyListController,
                                                inputType: TextInputType.name,
                                                searchInputDecoration:
                                                    InputDecoration(
                                                  labelText: 'Parties*',
                                                  hintText: 'Select Parties',
                                                ),
                                                // enabled: !controller.isEditMode,

                                                validator: (value) {
                                                  if (value == null ||
                                                      value.isEmpty) {
                                                    return "Please select a party";
                                                  }
                                                  return null;
                                                },

                                                maxSuggestionsInViewPort: 4,
                                                scrollbarAlwaysVisible: false,
                                                offset:
                                                    Offset(0, kToolbarHeight),
                                                itemHeight: (57),
                                                emptyWidget: Padding(
                                                  padding:
                                                      REdgeInsets.symmetric(
                                                          horizontal: 16,
                                                          vertical: 10),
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
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color: AcnooAppColors
                                                              .k02,
                                                        ),
                                                      ),
                                                      Row(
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
                                                      )
                                                    ],
                                                  ),
                                                ),

                                                suggestions: [
                                                  // First Item
                                                  AcnooDropdownSearchItem
                                                      .firstItem<Party>(
                                                    title:
                                                        'Showing Saved Parties',
                                                    subTitle: 'Add New',
                                                    onTap: () async {
                                                      FocusScope.of(context)
                                                          .unfocus();
                                                      await Get.toNamed(
                                                        '/parties-list',
                                                      )?.then((value) =>
                                                          controller.update());
                                                    },
                                                  ),

                                                  //Parties List
                                                  ...controller.customerList
                                                      .map(
                                                        (party) =>
                                                            AcnooDropdownSearchItem
                                                                .otherItems<
                                                                    Party>(
                                                          searchKey:
                                                              party.name!,
                                                          leadingTitle: Text(
                                                            party.name ?? '',
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: Color(
                                                                  0xff1A1A1A),
                                                            ),
                                                          ),
                                                          leadingSubtitle: Text(
                                                            party.phone ?? '',
                                                          ),
                                                          tralingTitle: Text(
                                                            'Balance',
                                                          ),
                                                          tralingSubtitle: Text(
                                                            "\$${(party.balance ?? 0).abs().addCommaSeparator}",
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 14,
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
                                                          ),
                                                          item: party,
                                                        ),
                                                      )
                                                      .toList(),
                                                ],

                                                onSearchTextChanged: (query) {
                                                  controller.selectedParty
                                                      .value = null;
                                                  controller.searchKey(query);

                                                  return controller.customerList
                                                      .map(
                                                        (party) =>
                                                            AcnooDropdownSearchItem
                                                                .otherItems<
                                                                    Party>(
                                                          searchKey:
                                                              party.name!,
                                                          leadingTitle: Text(
                                                            party.name ?? '',
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: Color(
                                                                  0xff1A1A1A),
                                                            ),
                                                          ),
                                                          leadingSubtitle: Text(
                                                            party.phone ?? '',
                                                          ),
                                                          tralingTitle: Text(
                                                            'Balance',
                                                          ),
                                                          tralingSubtitle: Text(
                                                            "\$${(party.balance ?? 0).abs().addCommaSeparator}",
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontSize: 14,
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
                                                          ),
                                                        ),
                                                      )
                                                      .toList();
                                                },
                                                onSuggestionTap: (selected) {
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                  controller.selectedParty(
                                                    selected.item,
                                                  );
                                                  controller.getCustomerList();
                                                },
                                              ),
                                              controller.customerList,
                                            ),
                                            RSizedBox(height: 20),
                                          ],
                                        ),
                                ),

                                //Warehouse
                                DropdownButtonFormField2(
                                  hint: Text('Select Warehouse'),
                                  decoration:
                                      InputDecoration(labelText: 'Warehouse'),
                                  style: AcnooDropdownStyle.textStyle,
                                  iconStyleData: AcnooDropdownStyle.iconStyle,
                                  dropdownStyleData:
                                      AcnooDropdownStyle.dropdownStyle,
                                  buttonStyleData:
                                      AcnooDropdownStyle.buttonStyle,
                                  items: [
                                    //First Item
                                    AcnooDropdownStyle.firstItem(
                                      title: 'Select Warehouse',
                                      actionTitle: '+ Add New',
                                      onTap: () async {
                                        controller.selectedWarehouse = null;
                                        await Get.offNamed(
                                          '/warehouse-list',
                                          //Sending blank object to trigger !=null condition on CategoryListView
                                          arguments: {},
                                        )?.then(
                                          (value) {
                                            controller.selectedWarehouse =
                                                value;
                                            controller.update();
                                          },
                                        );
                                      },
                                    ),

                                    //Brand List
                                    ...List.generate(
                                      controller
                                          .warehouseRepo.warehouseList.length,
                                      (index) => DropdownMenuItem(
                                        child: Text(controller.warehouseRepo
                                            .warehouseList[index].name),
                                        value: controller.warehouseRepo
                                            .warehouseList[index].id,
                                      ),
                                    )
                                  ],
                                  value: controller.selectedWarehouse,
                                  onChanged: (value) {
                                    controller.selectedWarehouse = value;
                                    controller.update();
                                  },
                                ).marginOnly(bottom: 20),

                                //Item Added
                                Column(
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(4),
                                        border: Border.all(
                                          color: AcnooAppColors.kLine,
                                        ),
                                      ),
                                      child: ExpansionWidget(
                                        initiallyExpanded: true,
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
                                        content: controller
                                                .selectedProducts.isEmpty
                                            ? Container(
                                                height: 100.h,
                                                alignment: Alignment.center,
                                                child:
                                                    Text('No item added yet!'),
                                              )
                                            : ListView.builder(
                                                physics:
                                                    NeverScrollableScrollPhysics(),
                                                shrinkWrap: true,
                                                itemCount: controller
                                                    .selectedProducts.length,
                                                itemBuilder: (context, index) {
                                                  final product = controller
                                                      .selectedProducts[index];

                                                  return Padding(
                                                    padding: REdgeInsets.only(
                                                      top: index == 0 ? 12 : 0,
                                                      bottom: index + 1 ==
                                                              controller
                                                                  .selectedProducts
                                                                  .length
                                                          ? 0
                                                          : 4,
                                                    ),
                                                    child: Slidable(
                                                      child: AddedItemWidget(
                                                        onTap: () async =>
                                                            await Get.toNamed(
                                                          '/add-items',
                                                          arguments: {
                                                            "fromPurchase":
                                                                false,
                                                            "isEditMode": true,
                                                            "item": product,
                                                          },
                                                        )?.then(
                                                          (value) {
                                                            controller
                                                                .handleUpdatingValues(
                                                              receivedAmount:
                                                                  controller
                                                                      .receivedAmountController
                                                                      .text,
                                                            );
                                                            controller.update();
                                                          },
                                                        ),
                                                        serialNo: index + 1,
                                                        productName:
                                                            product.productName,
                                                        freeQty: product
                                                            .freeQuantity
                                                            .toInt(),
                                                        productUnit:
                                                            product.unit?.name,
                                                        salePrice:
                                                            product.salePrice,
                                                        selectedQty: product
                                                            .quantity
                                                            .toInt(),
                                                        discount: product
                                                                .discountInPercent ??
                                                            0,
                                                        showItemName: controller
                                                            .drawerSettings[
                                                                'Items Section']![
                                                                'Item Name']!
                                                            .value,
                                                        showItemPrice: controller
                                                            .drawerSettings[
                                                                'Items Section']![
                                                                'Item Price']!
                                                            .value,
                                                        showItemQty: controller
                                                            .drawerSettings[
                                                                'Items Section']![
                                                                'Quantity']!
                                                            .value,
                                                        showFreeQty: controller
                                                            .drawerSettings[
                                                                'Items Section']![
                                                                'Free Items']!
                                                            .value,
                                                        showItemDiscount: controller
                                                            .drawerSettings[
                                                                'Items Section']![
                                                                'Discount']!
                                                            .value,
                                                        showItemTax: controller
                                                            .drawerSettings[
                                                                'Items Section']![
                                                                'Tax']!
                                                            .value,
                                                      ),
                                                      direction:
                                                          Axis.horizontal,
                                                      endActionPane: ActionPane(
                                                        motion: ScrollMotion(),
                                                        extentRatio: 0.18.w,
                                                        children: [
                                                          IconButton(
                                                            onPressed: () {
                                                              controller
                                                                  .salesRepo
                                                                  .items
                                                                  .remove(
                                                                product,
                                                              );
                                                              controller
                                                                  .handleUpdatingValues(
                                                                receivedAmount:
                                                                    controller
                                                                        .receivedAmountController
                                                                        .text,
                                                              );
                                                              controller
                                                                  .update();
                                                            },
                                                            icon: Icon(
                                                              IconlyBold.delete,
                                                              color:
                                                                  AcnooAppColors
                                                                      .k06,
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                      ),
                                    ),
                                    RSizedBox(height: 12),
                                    //Subtotal Amount
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Visibility(
                                          visible:
                                              controller.discountAmount > 0,
                                          child: Text.rich(
                                            TextSpan(
                                              text: 'Total Disc: ',
                                              children: [
                                                TextSpan(
                                                  text:
                                                      '\$${controller.discountAmount.addCommaSeparator}',
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
                                                      .copyWith(
                                                    color: AcnooAppColors.k02,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                color: AcnooAppColors.k03,
                                              ),
                                            ),
                                          ),
                                        ),

                                        //!This will be added to the next version of the app(Tax Feature)
                                        // Text(
                                        //   'Total Tax Amt:af0.0',
                                        //   style: AcnooTextStyle.kSubtitleText.copyWith(
                                        //     color: AcnooAppColors.k03,
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                    RSizedBox(height: 12),

                                    Visibility(
                                      visible:
                                          controller.salesRepo.items.isNotEmpty,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Flexible(
                                            child: Text.rich(
                                              TextSpan(
                                                text: 'Total Qty: ',
                                                children: [
                                                  TextSpan(
                                                    text:
                                                        '${controller.calculateTotalQty().addCommaSeparator}',
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      color: AcnooAppColors.k02,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  color: AcnooAppColors.k03,
                                                ),
                                              ),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                          Flexible(
                                            child: Text.rich(
                                              TextSpan(
                                                text: 'Subtotal: ',
                                                children: [
                                                  TextSpan(
                                                    text:
                                                        '\$${controller.subtotalAmount.addCommaSeparator}',
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      color: AcnooAppColors.k02,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  )
                                                ],
                                              ),
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                color: AcnooAppColors.k03,
                                              ),
                                              textAlign: TextAlign.end,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    RSizedBox(height: 16),

                                    //Add New Item Button
                                    GestureDetector(
                                      onTap: () async => await Get.toNamed(
                                          '/add-items',
                                          arguments: {
                                            "fromPurchase": false,
                                          })?.then(
                                        (value) {
                                          controller.handleUpdatingValues(
                                            receivedAmount: controller
                                                .receivedAmountController.text,
                                          );
                                          controller.update();
                                        },
                                      ),
                                      child: Container(
                                        padding:
                                            REdgeInsets.symmetric(vertical: 10),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: AcnooAppColors.kWhite,
                                          borderRadius:
                                              BorderRadius.circular(4),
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
                                    ),
                                    RSizedBox(height: 24),
                                  ],
                                ),

                                //Subtotal section
                                Container(
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    border: Border.all(
                                      color: AcnooAppColors.kLine,
                                      strokeAlign:
                                          BorderSide.strokeAlignOutside,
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
                                                borderRadius:
                                                    BorderRadius.vertical(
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
                                                      fontWeight:
                                                          FontWeight.w500,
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
                                                                //Discount In Percent
                                                                AcnooDiscountChip(
                                                                  chipController:
                                                                      controller
                                                                          .discountInPercentController,
                                                                  maxLength: 3,
                                                                  height: 35,
                                                                  chipColor:
                                                                      AcnooAppColors
                                                                          .k05,
                                                                  onTap: () =>
                                                                      AcnooUtils
                                                                          .clearIfZero(
                                                                    controller
                                                                        .discountInPercentController,
                                                                  ),
                                                                  onChanged:
                                                                      (value) {
                                                                    controller
                                                                        .handleDiscountAmount(
                                                                      subtotal:
                                                                          controller
                                                                              .subtotalAmount,
                                                                      isPercent:
                                                                          true,
                                                                    );

                                                                    controller
                                                                        .handleUpdatingValues(
                                                                      receivedAmount: controller
                                                                          .receivedAmountController
                                                                          .text,
                                                                      isPercentDiscount:
                                                                          true,
                                                                    );

                                                                    controller
                                                                        .update();
                                                                  },
                                                                ),
                                                                RSizedBox(
                                                                    width: 10),

                                                                //Discount In Cash
                                                                AcnooDiscountChip(
                                                                  chipController:
                                                                      controller
                                                                          .discountInCashController,
                                                                  onChanged:
                                                                      (value) {
                                                                    controller
                                                                        .handleDiscountAmount(
                                                                      subtotal:
                                                                          controller
                                                                              .subtotalAmount,
                                                                    );
                                                                    controller
                                                                        .handleUpdatingValues(
                                                                      receivedAmount: controller
                                                                          .receivedAmountController
                                                                          .text,
                                                                    );
                                                                    controller
                                                                        .update();
                                                                  },
                                                                  onTap: () => AcnooUtils
                                                                      .clearIfZero(
                                                                          controller
                                                                              .discountInCashController),
                                                                  height: 35,
                                                                  chipUnit:
                                                                      '\$',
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
                                                          'VAT',
                                                          style: AcnooTextStyle
                                                              .kSubtitleText
                                                              .copyWith(
                                                                  fontSize:
                                                                      14.spMax),
                                                        ),
                                                        Row(
                                                          children: [
                                                            //Tax In Percent
                                                            AcnooDiscountChip(
                                                              maxLength: 3,
                                                              chipController:
                                                                  controller
                                                                      .vatInPercentController,
                                                              height: 35,
                                                              chipColor:
                                                                  AcnooAppColors
                                                                      .k03,
                                                              onChanged:
                                                                  (value) {
                                                                controller
                                                                    .handleVatAmount(
                                                                  total: controller
                                                                      .totalAmount,
                                                                  isPercent:
                                                                      true,
                                                                );
                                                                controller
                                                                    .handleUpdatingValues(
                                                                  receivedAmount:
                                                                      controller
                                                                          .receivedAmountController
                                                                          .text,
                                                                  isPercentTax:
                                                                      true,
                                                                );
                                                                controller
                                                                    .update();
                                                              },
                                                              onTap: () => AcnooUtils
                                                                  .clearIfZero(
                                                                      controller
                                                                          .vatInPercentController),
                                                            ),
                                                            RSizedBox(
                                                                width: 10),

                                                            //Tax In Cash
                                                            AcnooDiscountChip(
                                                              chipController:
                                                                  controller
                                                                      .vatInCashController,
                                                              height: 35,
                                                              chipColor:
                                                                  AcnooAppColors
                                                                      .k03,
                                                              chipUnit: '\$',
                                                              onChanged:
                                                                  (value) {
                                                                controller
                                                                    .handleVatAmount(
                                                                  total: controller
                                                                      .totalAmount,
                                                                );
                                                                controller
                                                                    .handleUpdatingValues(
                                                                  receivedAmount:
                                                                      controller
                                                                          .receivedAmountController
                                                                          .text,
                                                                );
                                                                controller
                                                                    .update();
                                                              },
                                                              onTap: () => AcnooUtils
                                                                  .clearIfZero(
                                                                      controller
                                                                          .vatInCashController),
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
                                        padding: REdgeInsets.fromLTRB(
                                            10, 12, 10, 16),
                                        color: AcnooAppColors.kbg2,
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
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
                                                    decoration:
                                                        AcnooInputDecoration
                                                            .kUnstyledTextField,
                                                    child: Text(
                                                      "\$${num.tryParse(controller.grandTotal.toStringAsFixed(2))?.addCommaSeparator ?? 0}",
                                                      textAlign: TextAlign.end,
                                                      style: AcnooTextStyle
                                                          .kSubtitleText
                                                          .copyWith(
                                                        fontSize: 14.spMax,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                            RSizedBox(height: 16),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                //Received checkbox
                                                Row(
                                                  children: [
                                                    RSizedBox(
                                                      height: 16,
                                                      width: 16,
                                                      child: Obx(
                                                        () => Checkbox(
                                                          value: controller
                                                              .isReceived.value,
                                                          onChanged: (value) {
                                                            if (value != null &&
                                                                value) {
                                                              controller
                                                                      .paidAmount =
                                                                  controller
                                                                      .grandTotal;
                                                              controller
                                                                      .receivedAmountController
                                                                      .text =
                                                                  controller
                                                                      .paidAmount
                                                                      .toStringAsFixed(
                                                                          2);
                                                            } else {
                                                              controller
                                                                  .paidAmount = 0;
                                                              controller
                                                                  .receivedAmountController
                                                                  .clear();
                                                            }
                                                            controller
                                                                .handleUpdatingValues(
                                                              receivedAmount:
                                                                  controller
                                                                      .receivedAmountController
                                                                      .text,
                                                            );
                                                            controller
                                                                .isReceived(
                                                                    value);

                                                            controller.update();
                                                          },
                                                        ),
                                                      ),
                                                    ),
                                                    RSizedBox(width: 12),
                                                    Text(
                                                      'Received',
                                                      style: AcnooTextStyle
                                                          .kSubtitleText
                                                          .copyWith(
                                                        color:
                                                            Color(0xff1A1A1A),
                                                      ),
                                                    ),
                                                  ],
                                                ),

                                                //Received TextField
                                                RSizedBox(
                                                  width: 178,
                                                  child: TextFormField(
                                                    controller: controller
                                                        .receivedAmountController,
                                                    textAlign: TextAlign.end,
                                                    keyboardType:
                                                        TextInputType.number,
                                                    inputFormatters: <TextInputFormatter>[
                                                      // FilteringTextInputFormatter
                                                      //     .allow(RegExp(
                                                      //         r'^\d*\.?\d{0,2}'))
                                                      AcnooInputNumberFormatter
                                                          .commaSeparator,
                                                    ],
                                                    decoration:
                                                        AcnooInputDecoration
                                                            .kUnstyledTextField
                                                            .copyWith(
                                                      hintText: '\$0',
                                                    ),
                                                    onChanged: (value) {
                                                      final num _received =
                                                          num.tryParse(value) ??
                                                              0;
                                                      controller.paidAmount =
                                                          _received;
                                                      controller
                                                          .handleUpdatingValues(
                                                        receivedAmount: value,
                                                      );
                                                      controller.isReceived(
                                                        controller.calculateGrandTotalAmount(
                                                                discount: controller
                                                                    .discountAmount,
                                                                vat: controller
                                                                    .vatAmount) ==
                                                            _received,
                                                      );
                                                      controller.update();
                                                    },
                                                    onTap: () => AcnooUtils
                                                        .clearIfZero(controller
                                                            .receivedAmountController),
                                                    // validator: (value) {
                                                    //   if (value == null ||
                                                    //       value.isEmpty) {
                                                    //     return "Please enter amount";
                                                    //   }
                                                    //   return null;
                                                    // },
                                                  ),
                                                )
                                              ],
                                            ),
                                            RSizedBox(height: 16),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    controller.dueAmount < 0
                                                        ? 'Change Amount'
                                                        : 'Due Amount',
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      color: Color(0xff1a1a1a),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    '\$${(controller.dueAmount < 0 ? ((num.tryParse(controller.receivedAmountController.text.removeComma) ?? 0) - controller.grandTotal) : controller.dueAmount).toStringAsFixed(2)}',
                                                    textAlign: TextAlign.end,
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      fontSize: 14.spMax,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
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
                                        Text(
                                          controller
                                                  .paymentTypeRepo.paymentTypes
                                                  .firstWhereOrNull((element) =>
                                                      element.id ==
                                                      controller
                                                          .selectedPaymentType)
                                                  ?.name ??
                                              '',
                                        ),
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
                                  value: controller.selectedPaymentType,
                                  items: List.generate(
                                    controller
                                        .paymentTypeRepo.paymentTypes.length,
                                    (index) => DropdownMenuItem(
                                      child: Text(controller.paymentTypeRepo
                                          .paymentTypes[index].name),
                                      value: controller.paymentTypeRepo
                                          .paymentTypes[index].id,
                                    ),
                                  ),
                                  onChanged: (value) {
                                    controller.selectedPaymentType = value;
                                    controller.update();
                                  },
                                ),
                              ],
                            ),
                          ),
                          RSizedBox(height: 12),

                          //Loan Facilities
                          Visibility(
                            visible: controller.selectedPaymentType == 5,
                            child: Container(
                              margin: REdgeInsets.fromLTRB(20, 4, 20, 12),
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
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          '\$${controller.dueAmount.toStringAsFixed(2)}',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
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
                                        .drawerSettings['Loan']!['Interest']!
                                        .value,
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
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(fontSize: 14.sp),
                                              ),
                                              Row(
                                                children: [
                                                  //Interest In Percent
                                                  AcnooDiscountChip(
                                                    chipController: controller
                                                        .interestInPercentController,
                                                    height: 37,
                                                    width: 102,
                                                    onChanged: (value) {
                                                      controller
                                                          .handleInterestAmount(
                                                        loanAmount: controller
                                                            .dueAmount,
                                                        isPercent: true,
                                                      );
                                                      controller.update();
                                                    },
                                                    onTap: () => AcnooUtils
                                                        .clearIfZero(controller
                                                            .interestInPercentController),
                                                  ),
                                                  RSizedBox(width: 12),

                                                  //Interest In Cash
                                                  AcnooDiscountChip(
                                                    chipController: controller
                                                        .interestInCashController,
                                                    height: 37,
                                                    width: 102,
                                                    chipUnit: '\$',
                                                    onChanged: (value) {
                                                      controller
                                                          .handleInterestAmount(
                                                        loanAmount: controller
                                                            .dueAmount,
                                                      );
                                                      controller.update();
                                                    },
                                                    onTap: () => AcnooUtils
                                                        .clearIfZero(controller
                                                            .interestInCashController),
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
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              Text(
                                                '\$${controller.totalLoanAmount.toStringAsFixed(2)}',
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 20.sp,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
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
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color:
                                                            AcnooAppColors.k03,
                                                      ),
                                                    ),
                                                    RSizedBox(height: 8),

                                                    //Installment Count
                                                    AcnooDiscountChip(
                                                      chipController: controller
                                                          .numberOfInstallmentController,
                                                      height: 37,
                                                      width: 168,
                                                      chipUnit: 'No.',
                                                      onChanged: (value) {
                                                        controller
                                                            .calculateInstallment(
                                                          totalLoanAmount:
                                                              controller
                                                                  .totalLoanAmount,
                                                        );
                                                        controller.update();
                                                      },
                                                      onTap: () => AcnooUtils
                                                          .clearIfZero(controller
                                                              .numberOfInstallmentController),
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

                                                //Installment Amount
                                                AcnooDiscountChip(
                                                  chipController: controller
                                                      .installmentAmountController,
                                                  height: 37,
                                                  width: 168,
                                                  chipUnit: 'Amount',
                                                  onChanged: (value) {
                                                    controller
                                                        .calculateInstallment(
                                                      totalLoanAmount:
                                                          controller
                                                              .totalLoanAmount,
                                                      countInstallment: false,
                                                    );
                                                    controller.update();
                                                  },
                                                  onTap: () => AcnooUtils
                                                      .clearIfZero(controller
                                                          .installmentAmountController),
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
                                        .drawerSettings['Loan']!['Collect']!
                                        .value,
                                    child: Container(
                                      padding:
                                          REdgeInsets.fromLTRB(10, 20, 10, 16),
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
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              DropdownButton2(
                                                underline: SizedBox(),
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 14.sp,
                                                  color: AcnooAppColors.k02,
                                                ),
                                                customButton: Container(
                                                  padding:
                                                      REdgeInsets.symmetric(
                                                    horizontal: 10,
                                                    vertical: 8,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color:
                                                          AcnooAppColors.kLine,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        controller
                                                                .installmentTypeRepo
                                                                .installmentType
                                                                .firstWhereOrNull(
                                                                  (element) =>
                                                                      element
                                                                          .id ==
                                                                      controller
                                                                          .selectedinstallmentType,
                                                                )
                                                                ?.name ??
                                                            '',
                                                      ),
                                                      Icon(
                                                        UniconsLine.angle_down,
                                                        size: 16.sp,
                                                        color:
                                                            AcnooAppColors.k03,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                dropdownStyleData:
                                                    DropdownStyleData(
                                                        width: 110.w),
                                                value: controller
                                                    .selectedinstallmentType,
                                                items: controller
                                                    .installmentTypeRepo
                                                    .installmentType
                                                    .map(
                                                      (e) => DropdownMenuItem(
                                                        child: Text(e.name),
                                                        value: e.id,
                                                      ),
                                                    )
                                                    .toList(),
                                                onChanged: (value) {
                                                  controller
                                                          .selectedinstallmentType =
                                                      value;
                                                  controller.selectedDay
                                                      .clear();
                                                  controller.update();
                                                },
                                              ),
                                            ],
                                          ),
                                          RSizedBox(height: 16),
                                          if (controller
                                                      .selectedinstallmentType ==
                                                  1 ||
                                              controller
                                                      .selectedinstallmentType ==
                                                  2)
                                            RSizedBox(
                                              height: 42,
                                              child: ListView.builder(
                                                  shrinkWrap: true,
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  itemCount: controller
                                                      .installmentDaysRepo
                                                      .installmentDays
                                                      .length,
                                                  itemBuilder:
                                                      (context, index) {
                                                    final day = controller
                                                        .installmentDaysRepo
                                                        .installmentDays[index];
                                                    return Padding(
                                                      padding: REdgeInsets.only(
                                                          right: 8),
                                                      child: InkWell(
                                                        onTap: () => controller
                                                            .addInstallmentDays(
                                                          day: day,
                                                          installmentType: controller
                                                              .installmentTypeRepo
                                                              .installmentType
                                                              .firstWhere(
                                                                (element) =>
                                                                    element
                                                                        .id ==
                                                                    controller
                                                                        .selectedinstallmentType,
                                                              )
                                                              .name,
                                                        ),
                                                        child: Container(
                                                          height: 42.h,
                                                          width: 42.h,
                                                          alignment:
                                                              Alignment.center,
                                                          decoration:
                                                              BoxDecoration(
                                                            shape:
                                                                BoxShape.circle,
                                                            color: controller
                                                                    .selectedDay
                                                                    .contains(
                                                                        day)
                                                                ? AcnooAppColors
                                                                    .k09
                                                                : AcnooAppColors
                                                                    .kPrimary,
                                                          ),
                                                          child: Text(
                                                            "${day.numericNum}\n${day.shortName}",
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: AcnooTextStyle
                                                                .kSubtitleText
                                                                .copyWith(
                                                              fontFamily:
                                                                  'Inter',
                                                              fontSize: 14.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color:
                                                                  AcnooAppColors
                                                                      .kWhite,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  }),
                                            )
                                          else
                                            SizedBox.shrink()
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
                                              (value) {
                                                if (value != null) {
                                                  controller
                                                          .installmentStartDate
                                                          .text =
                                                      DateFormat('dd MMM yyyy')
                                                          .format(value);
                                                }
                                              },
                                            ),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                showScaffoldToast(
                                                  context: context,
                                                  message:
                                                      "Please select installment date",
                                                );
                                              }
                                              return null;
                                            },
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

                          // Mobile Banking
                          Visibility(
                            visible: controller.selectedPaymentType == 4,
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
                            ).paddingSymmetric(horizontal: 20, vertical: 12),
                          ),

                          //Bank
                          Visibility(
                            visible: controller.selectedPaymentType == 2,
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
                            ).paddingSymmetric(horizontal: 20, vertical: 12),
                          ),

                          //Cheque
                          Visibility(
                            visible: controller.selectedPaymentType == 3,
                            child: Padding(
                              padding: REdgeInsets.fromLTRB(20, 12, 20, 12),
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
                            visible: controller.selectedPaymentType == 3,
                            child: Padding(
                              padding: REdgeInsets.fromLTRB(20, 12, 20, 0),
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
                                          controller:
                                              controller.descriptionController,
                                          keyboardType: TextInputType.multiline,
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
                                              image: controller.image.value !=
                                                      null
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
        ),
      ),
    );
  }
}
