import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:searchfield/searchfield.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/helpers/number_formatter.dart';
import '../../../../../data/business/parties/parties_model.dart'
    as partiesModel;
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_dropdown_search_item.dart';
import '../controllers/add_sales_controller.dart';
import '../widgets/add_sales_drawer_settings.dart';
import '../widgets/added_item_widget.dart';
import '../widgets/custom_toggle.dart';

class AddSalesView extends StatelessWidget {
  const AddSalesView({super.key});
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
              Padding(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: [
                    AspectRatio(
                      aspectRatio: 127 / 32,
                      child: ObxValue(
                        (selected) => AcnooCustomToggle(
                          values: ['Credit', 'Cash'],
                          selectedValue: selected.value,
                          onChanged: controller.handleSalesMode,
                        ),
                        controller.selectedSalesMode,
                      ),
                    ),
                    const Gap(16),
                    InkResponse(
                      onTap: () =>
                          controller.scaffoldKey.currentState?.openEndDrawer(),
                      child: Icon(IconlyLight.setting, size: 24),
                    )
                  ],
                ),
              )
            ],
          ),

          //Action Buttons
          bottomNavigationBar: Container(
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
                const RSizedBox(width: 20),
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        if (controller.paidAmount > 0) {
                          if (controller.selectedPaymentType == null) {
                            return showScaffoldToast(
                              context: context,
                              message: 'Please select a payment type',
                            );
                          } else if (controller.selectedPaymentType == 6) {
                            return showScaffoldToast(
                              context: context,
                              message:
                                  "Change payment type if paid amount is greater than 0.",
                            );
                          }
                        }
                        controller.isEditMode
                            ? controller.handleEditingSales()
                            : controller.handleAddingSales();
                      }
                    },
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text('Save'),
                  ),
                ),
              ],
            ),
          ),

          endDrawer: AddSalesSettingsDrawer(controller: controller),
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
            child: SingleChildScrollView(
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
                          Column(
                            children: [
                              Row(
                                children: [
                                  //Invoice Field
                                  Expanded(
                                    child: TextFormField(
                                      readOnly: true,
                                      controller:
                                          controller.invoiceNoController,
                                      decoration: InputDecoration(
                                        // contentPadding: REdgeInsets.fromLTRB(14, 12, 8, 12),
                                        labelText: 'Invoice No',
                                        hintText: 'Enter Invoice',
                                      ),
                                    ).marginOnly(right: 10),
                                  ),

                                  //Date Field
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
                                        (selectedDate) => selectedDate == null
                                            ? null
                                            : controller.dateController.text =
                                                DateFormat('dd/MM/yyyy').format(
                                                selectedDate,
                                              ),
                                      ),
                                    ),
                                  ),

                                  //Time Field
                                  Visibility(
                                    visible: controller.drawerSettings[
                                            'transaction_header']?['time'] ??
                                        false,
                                    child: Expanded(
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
                                          (selectedTime) => selectedTime == null
                                              ? null
                                              : controller.timeController.text =
                                                  selectedTime.format(context),
                                        ),
                                      ).marginOnly(left: 10),
                                    ),
                                  )
                                ],
                              ),
                              const RSizedBox(height: 16),
                            ],
                          ),

                          //Party Details
                          controller.selectedSalesMode == "Cash"
                              ? Column(
                                  children: [
                                    TextFormField(
                                      controller:
                                          controller.buyerNameController,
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
                                    const RSizedBox.vertical(20),
                                    TextFormField(
                                      controller:
                                          controller.buyerPhoneController,
                                      keyboardType: TextInputType.phone,
                                      decoration: InputDecoration(
                                        labelText: 'Buyer Phone Number',
                                        hintText: 'Enter buyer\'s phone number',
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
                                                    '${AcnooUtils.businessCurrency}${controller.selectedParty.value?.balance?.abs().addCommaSeparator ?? 0}',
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
                                    const RSizedBox(height: 6),

                                    //Party List
                                    ObxValue(
                                      (customerList) =>
                                          SearchField<partiesModel.Party>(
                                        controller:
                                            controller.partyListController,
                                        searchInputDecoration: InputDecoration(
                                          labelText: 'Party Name*',
                                          hintText: 'Enter Party Name',
                                        ),
                                        emptyWidget:
                                            AcnooDropdownSearchItem.emptyItem(
                                          notFoundText: 'Party Not Found!',
                                          onTrailingTap: () async {
                                            FocusScope.of(context).unfocus();
                                            await Get.toNamed(
                                              '/add-parties',
                                              arguments: {'isEditMode': false},
                                            )?.then((_) => controller
                                                .updateCustomerList());
                                          },
                                        ),
                                        inputType: TextInputType.name,
                                        itemHeight: kToolbarHeight,
                                        offset: Offset(0, kToolbarHeight - 8),
                                        suggestions: [
                                          // First Item
                                          AcnooDropdownSearchItem.firstItem<
                                              partiesModel.Party>(
                                            title: 'Showing Saved Parties',
                                            subTitle: 'Add New',
                                            onTap: () async {
                                              FocusScope.of(context).unfocus();
                                              await Get.toNamed(
                                                '/add-parties',
                                                arguments: {
                                                  'isEditMode': false
                                                },
                                              )?.then((_) => controller
                                                  .updateCustomerList());
                                            },
                                          ),

                                          // Other Suppliers
                                          ...List.generate(
                                            customerList.length,
                                            (index) {
                                              final _sCustomer = controller
                                                  .customerList[index];
                                              return AcnooDropdownSearchItem
                                                  .otherItems<
                                                      partiesModel.Party>(
                                                item: _sCustomer,
                                                searchKey: _sCustomer?.name ??
                                                    _sCustomer?.email ??
                                                    _sCustomer?.phone ??
                                                    '',
                                                leadingTitle: Text.rich(
                                                  TextSpan(
                                                    text: _sCustomer?.name ??
                                                        'N/A',
                                                    children: [
                                                      TextSpan(
                                                        text:
                                                            " (${switch (_sCustomer?.partyType) {
                                                          "1" => "Supplier",
                                                          "2" => "Dealer",
                                                          "3" => "Retailer",
                                                          "4" => "Wholesaler",
                                                          _ => '',
                                                        }})",
                                                        style: Theme.of(context)
                                                            .textTheme
                                                            .bodySmall
                                                            ?.copyWith(
                                                              color: switch (
                                                                  _sCustomer
                                                                      ?.partyType) {
                                                                "1" =>
                                                                  AcnooAppColors
                                                                      .k09,
                                                                "2" =>
                                                                  AcnooAppColors
                                                                      .k07,
                                                                "3" =>
                                                                  AcnooAppColors
                                                                      .kPrimary,
                                                                "4" =>
                                                                  AcnooAppColors
                                                                      .k06,
                                                                _ => null,
                                                              },
                                                            ),
                                                      ),
                                                    ],
                                                  ),
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyLarge,
                                                ),
                                                leadingSubtitle: Text(
                                                  _sCustomer?.phone ?? '',
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
                                                      .copyWith(
                                                    fontSize: 13,
                                                    color: AcnooAppColors.k03,
                                                  ),
                                                ),
                                                tralingTitle: Text(
                                                  "Balance",
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
                                                      .copyWith(
                                                    fontSize: 13,
                                                    color: AcnooAppColors.k03,
                                                  ),
                                                ),
                                                tralingSubtitle: Text(
                                                  "${AcnooUtils.businessCurrency}${(_sCustomer?.balance ?? 0).abs().addCommaSeparator}",
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
                                                      .copyWith(
                                                    fontSize: 14,
                                                    color: switch (_sCustomer
                                                        ?.balanceInfo
                                                        ?.openingBalanceType) {
                                                      "Advance" =>
                                                        AcnooAppColors.k09,
                                                      "Due" =>
                                                        AcnooAppColors.k05,
                                                      _ => AcnooAppColors.k05
                                                    },
                                                  ),
                                                ),
                                              );
                                            },
                                          )
                                        ],
                                        maxSuggestionsInViewPort: 4,
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return "Please select a party";
                                          } else if (controller
                                                  .selectedParty.value ==
                                              null) {
                                            return "Please select a valid party";
                                          }
                                          return null;
                                        },
                                        onSearchTextChanged: (query) {
                                          controller.selectedParty.value = null;
                                          final _filteredList =
                                              controller.handleSearch(
                                            query: query,
                                          );

                                          return [
                                            // First Item
                                            AcnooDropdownSearchItem.firstItem<
                                                partiesModel.Party>(
                                              title: 'Showing Saved Parties',
                                              subTitle: 'Add New',
                                              onTap: () async {
                                                FocusScope.of(context)
                                                    .unfocus();
                                                await Get.toNamed(
                                                  '/parties-list',
                                                )?.then((value) async {
                                                  controller.update();
                                                });
                                              },
                                            ),

                                            // Filtered Supplier's List
                                            ...List.generate(
                                              _filteredList.length,
                                              (index) {
                                                final _sCustomer =
                                                    _filteredList[index];
                                                return AcnooDropdownSearchItem
                                                    .otherItems<
                                                        partiesModel.Party>(
                                                  item: _sCustomer,
                                                  searchKey: _sCustomer?.name ??
                                                      _sCustomer?.email ??
                                                      _sCustomer?.phone ??
                                                      '',
                                                  leadingTitle: Text.rich(
                                                    TextSpan(
                                                      text: _sCustomer?.name ??
                                                          'N/A',
                                                      children: [
                                                        TextSpan(
                                                          text:
                                                              " (${switch (_sCustomer?.partyType) {
                                                            "1" => "Supplier",
                                                            "2" => "Dealer",
                                                            "3" => "Retailer",
                                                            "4" => "Wholesaler",
                                                            _ => '',
                                                          }})",
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodySmall
                                                                  ?.copyWith(
                                                                    color: switch (
                                                                        _sCustomer
                                                                            ?.partyType) {
                                                                      "1" =>
                                                                        AcnooAppColors
                                                                            .k09,
                                                                      "2" =>
                                                                        AcnooAppColors
                                                                            .k06,
                                                                      "3" =>
                                                                        AcnooAppColors
                                                                            .kPrimary,
                                                                      "4" =>
                                                                        AcnooAppColors
                                                                            .k07,
                                                                      _ => null,
                                                                    },
                                                                  ),
                                                        ),
                                                      ],
                                                    ),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyLarge,
                                                  ),
                                                  leadingSubtitle: Text(
                                                    _sCustomer?.phone ?? '',
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      fontSize: 13,
                                                      color: AcnooAppColors.k03,
                                                    ),
                                                  ),
                                                  tralingTitle: Text(
                                                    "Balance",
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      fontSize: 13,
                                                      color: AcnooAppColors.k03,
                                                    ),
                                                  ),
                                                  tralingSubtitle: Text(
                                                    "${AcnooUtils.businessCurrency}${(_sCustomer?.balance ?? 0).abs().addCommaSeparator}",
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      fontSize: 14,
                                                      color: switch (_sCustomer
                                                          ?.balanceInfo
                                                          ?.openingBalanceType) {
                                                        "Advance" =>
                                                          AcnooAppColors.k09,
                                                        "Due" =>
                                                          AcnooAppColors.k05,
                                                        _ => AcnooAppColors.k05
                                                      },
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ];
                                        },
                                        onSuggestionTap: (selected) {
                                          FocusScope.of(context).unfocus();
                                          /*
                                          controller.handleChangingParty(
                                            selected.item,
                                          );
                                          */
                                          controller.selectedParty(
                                            selected.item,
                                          );
                                          controller.handleUpdatingValues(
                                            receivedAmount: controller
                                                .receivedAmountController.text,
                                          );
                                          controller.update();
                                        },
                                      ),
                                      controller.customerList,
                                    ).marginOnly(bottom: 20),
                                    const RSizedBox(height: 20),
                                  ],
                                ),

                          //Warehouse
                          DropdownButtonFormField2<int?>(
                            hint: Text('Select Warehouse'),
                            decoration: InputDecoration(labelText: 'Warehouse'),
                            style: AcnooDropdownStyle.textStyle,
                            iconStyleData: AcnooDropdownStyle.iconStyle,
                            buttonStyleData: AcnooDropdownStyle.buttonStyle,
                            dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                            menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
                            items: [
                              //First Item
                              AcnooDropdownStyle.firstItem<int?>(
                                title: 'Select Warehouse',
                                actionTitle: '+ Add New',
                                value: -1,
                                onTap: () async {
                                  controller.selectedWarehouse = null;
                                  await Get.offNamed(
                                    '/warehouse-list',
                                    //Sending blank object to trigger !=null condition on CategoryListView
                                    arguments: {},
                                  )?.then(
                                    (value) {
                                      controller.selectedWarehouse = value;
                                      controller.update();
                                    },
                                  );
                                },
                              ),

                              //Warehouse List
                              DropdownMenuItem<int?>(
                                child: Text('In-house'),
                                value: null,
                              ),
                              ...List.generate(
                                controller.warehouseRepo.warehouseList.length,
                                (index) => DropdownMenuItem<int?>(
                                  child: Text(controller.warehouseRepo
                                          .warehouseList[index].name ??
                                      'N/A'),
                                  value: controller
                                      .warehouseRepo.warehouseList[index].id,
                                ),
                              ),
                            ],
                            value: controller.selectedWarehouse,
                            onChanged: controller.selectedProducts.isNotEmpty
                                ? null
                                : (value) {
                                    controller.selectedWarehouse = value;
                                    controller.update();
                                  },
                          ).marginOnly(bottom: 20),

                          //Item Added
                          Column(
                            children: [
                              FormField<List<TransactionableProduct>>(
                                key: controller.itemState,
                                initialValue: controller.selectedProducts,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Item cannot be empty';
                                  }
                                  return null;
                                },
                                builder: (field) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                          border: Border.all(
                                            color: field.hasError
                                                ? AcnooAppColors.k06
                                                : AcnooAppColors.kLine,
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
                                                horizontal: 12,
                                                vertical: 10,
                                              ),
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
                                                  Text(
                                                    'Item Added',
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                      fontSize: 15.sp,
                                                      fontWeight:
                                                          FontWeight.w500,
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
                                                  child: Text(
                                                      'No item added yet!'),
                                                )
                                              : ListView.builder(
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  shrinkWrap: true,
                                                  addAutomaticKeepAlives: false,
                                                  itemCount: controller
                                                      .selectedProducts.length,
                                                  itemBuilder:
                                                      (context, index) {
                                                    final product = controller
                                                            .selectedProducts[
                                                        index];

                                                    final _variation = [
                                                      product
                                                          .variation
                                                          ?.firstOrNull
                                                          ?.color
                                                          ?.name,
                                                      product
                                                          .variation
                                                          ?.firstOrNull
                                                          ?.size
                                                          ?.name,
                                                      product
                                                          .variation
                                                          ?.firstOrNull
                                                          ?.weight
                                                          ?.name,
                                                      product
                                                          .variation
                                                          ?.firstOrNull
                                                          ?.capacity
                                                          ?.name,
                                                      product
                                                          .variation
                                                          ?.firstOrNull
                                                          ?.type
                                                          ?.name,
                                                    ];

                                                    return Padding(
                                                      padding: REdgeInsets.only(
                                                        top:
                                                            index == 0 ? 12 : 0,
                                                        bottom: index + 1 ==
                                                                controller
                                                                    .selectedProducts
                                                                    .length
                                                            ? 0
                                                            : 4,
                                                      ),
                                                      child: Slidable(
                                                        key: ValueKey(
                                                          product.hashCode,
                                                        ),
                                                        child: AddedItemWidget(
                                                          onTap: () async =>
                                                              await Get.toNamed(
                                                            '/add-items',
                                                            arguments: {
                                                              "fromPurchase":
                                                                  false,
                                                              "isEditMode":
                                                                  true,
                                                              "item": product,
                                                              "index": index,
                                                              "party_type": controller
                                                                  .selectedParty
                                                                  .value
                                                                  ?.partyType,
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
                                                              controller
                                                                  .update();
                                                            },
                                                          ),
                                                          warehouseName: product
                                                              .warehouseName,
                                                          variation: _variation,
                                                          serialNo: index + 1,
                                                          productName: product
                                                              .productName,
                                                          freeQty: product
                                                              .freeQuantity
                                                              .toInt(),
                                                          productUnit: product
                                                              .unit?.name,
                                                          salePrice: switch (
                                                              controller
                                                                  .selectedParty
                                                                  .value
                                                                  ?.partyType) {
                                                            "2" => product
                                                                .dealerPrice,
                                                            "3" =>
                                                              product.salePrice,
                                                            "4" => product
                                                                .wholesalePrice,
                                                            _ =>
                                                              product.salePrice,
                                                          },
                                                          selectedQty: product
                                                              .quantity
                                                              .toInt(),
                                                          discount: product
                                                                  .discount ??
                                                              0,
                                                          discountInPercent:
                                                              product.discountInPercent ??
                                                                  0,
                                                          showItemName: true,
                                                          showItemQty: true,
                                                          showItemPrice: controller
                                                                          .drawerSettings[
                                                                      'item_info']![
                                                                  'sale_price'] ??
                                                              false,
                                                          showFreeQty: controller
                                                                          .drawerSettings[
                                                                      'item_info']
                                                                  ?[
                                                                  'free_quantity'] ??
                                                              false,
                                                          showItemDiscount:
                                                              controller.drawerSettings[
                                                                          'item_info']
                                                                      ?[
                                                                      'discount'] ??
                                                                  false,
                                                          showItemTax: controller
                                                                          .drawerSettings[
                                                                      'item_info']
                                                                  ?['tax'] ??
                                                              false,
                                                        ),
                                                        direction:
                                                            Axis.horizontal,
                                                        endActionPane:
                                                            ActionPane(
                                                          motion:
                                                              ScrollMotion(),
                                                          extentRatio: 0.18.w,
                                                          children: [
                                                            IconButton(
                                                              onPressed: () {
                                                                controller
                                                                    .salesRepo
                                                                    .items
                                                                    .remove(
                                                                        product);
                                                                controller
                                                                    .update();
                                                              },
                                                              icon: Icon(
                                                                IconlyBold
                                                                    .delete,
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
                                      if (field.hasError)
                                        Text(
                                          field.errorText!,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                color: AcnooAppColors.k06,
                                              ),
                                        )
                                    ],
                                  );
                                },
                              ),

                              //Subtotal Amount
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Visibility(
                                    visible: controller.discountAmount > 0,
                                    child: Text.rich(
                                      TextSpan(
                                        text: 'Total Disc: ',
                                        children: [
                                          TextSpan(
                                            text:
                                                '${AcnooUtils.businessCurrency}${controller.discountAmount.addCommaSeparator}',
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              color: AcnooAppColors.k02,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                        style: AcnooTextStyle.kSubtitleText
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
                              const RSizedBox(height: 12),

                              Visibility(
                                visible: controller.salesRepo.items.isNotEmpty,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                          style: AcnooTextStyle.kSubtitleText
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
                                                  '${AcnooUtils.businessCurrency}${controller.calculateSubtotalAmount().addCommaSeparator}',
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                color: AcnooAppColors.k02,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            )
                                          ],
                                        ),
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          color: AcnooAppColors.k03,
                                        ),
                                        textAlign: TextAlign.end,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const RSizedBox(height: 16),

                              //Add New Item Button
                              Row(
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: GestureDetector(
                                      onTap: () async => await Get.toNamed(
                                          '/add-items',
                                          arguments: {
                                            "fromPurchase": false,
                                            "warehouseId":
                                                controller.selectedWarehouse,
                                            "party_type": controller
                                                .selectedParty.value?.partyType,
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
                                            const RSizedBox(width: 4),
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
                                  ),
                                  InkResponse(
                                    //TODO: Add Barcode scan
                                    onTap: () => controller.scanBarcode(),
                                    child: Container(
                                      margin: EdgeInsets.only(left: 10),
                                      padding: const EdgeInsets.all(10),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            color: AcnooAppColors
                                                .kTextFiledBorder),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Icon(
                                        MdiIcons.barcodeScan,
                                        size: 24,
                                        color: AcnooAppColors.kPrimary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const RSizedBox(height: 24),
                            ],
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
                                  visible: (controller.drawerSettings[
                                                  'taxes_discount_total']
                                              ?['discount'] ??
                                          false) ||
                                      (controller.drawerSettings[
                                              'taxes_discount_total']?['vat'] ??
                                          false),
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
                                            // VAT Amount
                                            Visibility(
                                              visible: (controller
                                                              .drawerSettings[
                                                          'taxes_discount_total']
                                                      ?['vat'] ??
                                                  false),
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
                                                            fontSize: 14.spMax),
                                                  ),
                                                  Row(
                                                    children: [
                                                      //Tax In Percent
                                                      AcnooDiscountChip(
                                                        chipController: controller
                                                            .vatInPercentController,
                                                        height: 35,
                                                        chipColor:
                                                            AcnooAppColors.k03,
                                                        onChanged: (value) {
                                                          controller
                                                              .handleVatAmount(
                                                            subTotal: controller
                                                                .subtotalAmount,
                                                            isPercent: true,
                                                          );
                                                          controller
                                                              .handleUpdatingValues(
                                                            receivedAmount:
                                                                controller
                                                                    .receivedAmountController
                                                                    .text,
                                                            isPercentTax: true,
                                                          );
                                                          controller.update();
                                                        },
                                                        inputFormatters: [
                                                          AcnooInputNumberFormatter
                                                              .percentSeparator,
                                                        ],
                                                        onTap: () => AcnooUtils
                                                            .clearIfZero(controller
                                                                .vatInPercentController),
                                                      ),
                                                      const RSizedBox(
                                                          width: 10),

                                                      //Tax In Cash
                                                      AcnooDiscountChip(
                                                        chipController: controller
                                                            .vatInCashController,
                                                        height: 35,
                                                        chipColor:
                                                            AcnooAppColors.k03,
                                                        chipUnit: '\$',
                                                        onChanged: (value) {
                                                          controller
                                                              .handleVatAmount(
                                                            subTotal: controller
                                                                .subtotalAmount,
                                                          );
                                                          controller
                                                              .handleUpdatingValues(
                                                            receivedAmount:
                                                                controller
                                                                    .receivedAmountController
                                                                    .text,
                                                          );
                                                          controller.update();
                                                        },
                                                        inputFormatters: [
                                                          AcnooInputNumberFormatter
                                                              .commaSeparator,
                                                        ],
                                                        onTap: () => AcnooUtils
                                                            .clearIfZero(controller
                                                                .vatInCashController),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ).marginOnly(bottom: 12),
                                            ),

                                            //Discount
                                            Visibility(
                                              visible: (controller
                                                              .drawerSettings[
                                                          'taxes_discount_total']
                                                      ?['discount'] ??
                                                  false),
                                              child: Row(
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
                                                      //Discount In Percent
                                                      AcnooDiscountChip(
                                                        chipController: controller
                                                            .discountInPercentController,
                                                        height: 35,
                                                        chipColor:
                                                            AcnooAppColors.k05,
                                                        inputFormatters: [
                                                          AcnooInputNumberFormatter
                                                              .percentSeparator
                                                        ],
                                                        onTap: () => AcnooUtils
                                                            .clearIfZero(
                                                          controller
                                                              .discountInPercentController,
                                                        ),
                                                        onChanged: (value) {
                                                          controller
                                                              .handleDiscountAmount(
                                                            subtotal: controller
                                                                .subtotalAmount,
                                                            isPercent: true,
                                                          );

                                                          controller
                                                              .handleUpdatingValues(
                                                            receivedAmount:
                                                                controller
                                                                    .receivedAmountController
                                                                    .text,
                                                            isPercentDiscount:
                                                                true,
                                                          );

                                                          controller.update();
                                                        },
                                                      ),
                                                      const RSizedBox(
                                                          width: 10),

                                                      //Discount In Cash
                                                      AcnooDiscountChip(
                                                        chipController: controller
                                                            .discountInCashController,
                                                        onChanged: (value) {
                                                          controller
                                                              .handleDiscountAmount(
                                                            subtotal: controller
                                                                .subtotalAmount,
                                                          );
                                                          controller
                                                              .handleUpdatingValues(
                                                            receivedAmount:
                                                                controller
                                                                    .receivedAmountController
                                                                    .text,
                                                          );
                                                          controller.update();
                                                        },
                                                        inputFormatters: [
                                                          AcnooInputNumberFormatter
                                                              .commaSeparator,
                                                        ],
                                                        onTap: () => AcnooUtils
                                                            .clearIfZero(
                                                          controller
                                                              .discountInCashController,
                                                        ),
                                                        height: 35,
                                                        chipUnit: '\$',
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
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
                                                "${AcnooUtils.businessCurrency}${num.tryParse(controller.calculateGrandTotalAmount(discount: controller.discountAmount, vat: controller.vatAmount).toString())?.addCommaSeparator ?? 0}",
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
                                      const RSizedBox(height: 16),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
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
                                                        controller.paidAmount =
                                                            controller
                                                                .grandTotal;
                                                        controller
                                                                .receivedAmountController
                                                                .text =
                                                            controller
                                                                .paidAmount
                                                                .addCommaSeparator;
                                                      } else {
                                                        controller.paidAmount =
                                                            0;
                                                        controller
                                                            .receivedAmountController
                                                            .clear();
                                                      }
                                                      controller
                                                          .handleUpdatingValues(
                                                        receivedAmount: controller
                                                            .receivedAmountController
                                                            .text,
                                                      );
                                                      controller
                                                          .isReceived(value);
                                                      if ((value ?? false) &&
                                                          controller
                                                                  .selectedPaymentType ==
                                                              6) {
                                                        controller
                                                                .selectedPaymentType =
                                                            null;
                                                      }

                                                      controller.update();
                                                    },
                                                  ),
                                                ),
                                              ),
                                              const RSizedBox(width: 12),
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
                                                AcnooInputNumberFormatter
                                                    .commaSeparator,
                                              ],
                                              decoration: AcnooInputDecoration
                                                  .kUnstyledTextField
                                                  .copyWith(
                                                hintText:
                                                    '${AcnooUtils.businessCurrency}0',
                                              ),
                                              onChanged: (value) {
                                                final num _received =
                                                    num.tryParse(
                                                          value.removeComma,
                                                        ) ??
                                                        0;
                                                controller.paidAmount =
                                                    _received;
                                                controller.handleUpdatingValues(
                                                  receivedAmount: value,
                                                );

                                                if (_received > 0 &&
                                                    controller
                                                            .selectedPaymentType ==
                                                        6) {
                                                  controller
                                                          .selectedPaymentType =
                                                      null;
                                                }

                                                final _isReceived = controller
                                                        .calculateGrandTotalAmount(
                                                      discount: controller
                                                          .discountAmount,
                                                      vat: controller.vatAmount,
                                                    ) ==
                                                    _received;
                                                controller
                                                    .isReceived(_isReceived);
                                                controller.update();
                                              },
                                              onTap: () =>
                                                  AcnooUtils.clearIfZero(
                                                controller
                                                    .receivedAmountController,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      const RSizedBox(height: 16),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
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
                                              '${AcnooUtils.businessCurrency}${(controller.dueAmount < 0 ? ((num.tryParse(controller.receivedAmountController.text.removeComma) ?? 0) - controller.calculateGrandTotalAmount(discount: controller.discountAmount, vat: controller.vatAmount)) : controller.dueAmount).addCommaSeparator}',
                                              textAlign: TextAlign.end,
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                fontSize: 14.spMax,
                                                fontWeight: FontWeight.w500,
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

                          // Due Date
                          Visibility(
                            visible: controller.selectedPaymentType != 5 &&
                                controller.dueAmount > 0,
                            child: TextFormField(
                              controller: controller.dueDateController,
                              readOnly: true,
                              decoration: InputDecoration(
                                labelText: 'Due Date',
                                hintText: 'Select Due Date',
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
                                (selectedDate) => selectedDate == null
                                    ? null
                                    : controller.dateController.text =
                                        DateFormat('dd/MM/yyyy').format(
                                        selectedDate,
                                      ),
                              ),
                            ).marginOnly(top: 20.h),
                          )
                        ],
                      ),
                    ),

                    //Payment Type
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
                                'Payment Type',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 14,
                                  color: AcnooAppColors.k03,
                                ),
                              ),
                              const RSizedBox(width: 6),
                              Icon(
                                IconlyBold.wallet,
                                size: 20.sp,
                                color: AcnooAppColors.kPrimary,
                              ),
                            ],
                          ),
                          DropdownButton2<int?>(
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
                                    controller.paymentTypeRepo.paymentTypes
                                            .firstWhereOrNull(
                                              (element) =>
                                                  element.id ==
                                                  controller
                                                      .selectedPaymentType,
                                            )
                                            ?.name ??
                                        'Select One',
                                  ),
                                  const RSizedBox(width: 6),
                                  Icon(
                                    UniconsLine.angle_down,
                                    size: 16.sp,
                                    color: AcnooAppColors.k03,
                                  ),
                                ],
                              ),
                            ),
                            dropdownStyleData: DropdownStyleData(
                              width: 135.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                                fontSize: 13.spMax,
                                color: AcnooAppColors.kParagraphColor),
                            value: controller.selectedPaymentType,
                            items: controller.paymentTypeRepo.paymentTypes
                                .where((element) {
                                  if (controller.selectedSalesMode.value ==
                                      "Cash") {
                                    return element.name != "Due";
                                  }
                                  return true;
                                })
                                .map((item) => DropdownMenuItem<int?>(
                                    child: Text(item.name), value: item.id))
                                .toList(),
                            onChanged: (value) {
                              controller.selectedPaymentType = value;
                              controller.update();
                            },
                          ),
                        ],
                      ),
                    ),
                    const RSizedBox(height: 12),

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
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    '${AcnooUtils.businessCurrency}${controller.dueAmount.toStringAsFixed(2)}',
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
                              visible: (controller.drawerSettings['loan']
                                      ?['interest'] ??
                                  false),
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
                                            //Interest In Percent
                                            AcnooDiscountChip(
                                              chipController: controller
                                                  .interestInPercentController,
                                              height: 37,
                                              width: 102,
                                              onChanged: (value) {
                                                controller.handleInterestAmount(
                                                  loanAmount:
                                                      controller.dueAmount,
                                                  isPercent: true,
                                                );
                                                controller.update();
                                              },
                                              inputFormatters: [
                                                AcnooInputNumberFormatter
                                                    .percentSeparator,
                                              ],
                                              onTap: () => AcnooUtils
                                                  .clearIfZero(controller
                                                      .interestInPercentController),
                                            ),
                                            const RSizedBox(width: 12),

                                            //Interest In Cash
                                            AcnooDiscountChip(
                                              chipController: controller
                                                  .interestInCashController,
                                              height: 37,
                                              width: 102,
                                              chipUnit: '\$',
                                              onChanged: (value) {
                                                controller.handleInterestAmount(
                                                  loanAmount:
                                                      controller.dueAmount,
                                                );
                                                controller.update();
                                              },
                                              inputFormatters: [
                                                AcnooInputNumberFormatter
                                                    .commaSeparator,
                                              ],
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
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          '${AcnooUtils.businessCurrency}${controller.totalLoanAmount.toStringAsFixed(2)}',
                                          style: AcnooTextStyle.kSubtitleText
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
                              visible: (controller.drawerSettings['loan']
                                          ?['Number_of_installment'] ??
                                      false) ||
                                  (controller.drawerSettings['loan']
                                          ?['amount_of_installment'] ??
                                      false),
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
                                      visible:
                                          (controller.drawerSettings['loan']
                                                  ?['Number_of_installment'] ??
                                              false),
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
                                              const RSizedBox(height: 8),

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
                                                    totalLoanAmount: controller
                                                        .totalLoanAmount,
                                                  );
                                                  controller.update();
                                                },
                                                inputFormatters: [
                                                  AcnooInputNumberFormatter
                                                      .commaSeparator
                                                ],
                                                onTap: () => AcnooUtils
                                                    .clearIfZero(controller
                                                        .numberOfInstallmentController),
                                              ),
                                            ],
                                          ),
                                          const RSizedBox(width: 10)
                                        ],
                                      ),
                                    ),

                                    //Amount Of Installment
                                    Visibility(
                                      visible:
                                          (controller.drawerSettings['loan']
                                                  ?['amount_of_installment'] ??
                                              false),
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
                                          const RSizedBox(height: 8),

                                          //Installment Amount
                                          AcnooDiscountChip(
                                            chipController: controller
                                                .installmentAmountController,
                                            height: 37,
                                            width: 168,
                                            chipUnit: 'Amount',
                                            onChanged: (value) {
                                              controller.calculateInstallment(
                                                totalLoanAmount:
                                                    controller.totalLoanAmount,
                                                countInstallment: false,
                                              );
                                              controller.update();
                                            },
                                            inputFormatters: [
                                              AcnooInputNumberFormatter
                                                  .commaSeparator
                                            ],
                                            onTap: () => AcnooUtils.clearIfZero(
                                                controller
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
                              visible: (controller.drawerSettings['loan']
                                      ?['collect'] ??
                                  false),
                              child: Container(
                                padding: REdgeInsets.fromLTRB(10, 20, 10, 16),
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom:
                                        BorderSide(color: AcnooAppColors.kLine),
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
                                                Text(
                                                  controller.installmentTypeRepo
                                                          .installmentType
                                                          .firstWhereOrNull(
                                                            (element) =>
                                                                element.id ==
                                                                controller
                                                                    .selectedinstallmentType,
                                                          )
                                                          ?.name ??
                                                      '',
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
                                              .selectedinstallmentType,
                                          items: controller.installmentTypeRepo
                                              .installmentType
                                              .map(
                                                (e) => DropdownMenuItem(
                                                  child: Text(e.name),
                                                  value: e.id,
                                                ),
                                              )
                                              .toList(),
                                          onChanged: (value) {
                                            controller.selectedinstallmentType =
                                                value;
                                            controller.selectedDay.clear();
                                            controller.update();
                                          },
                                        ),
                                      ],
                                    ),
                                    const RSizedBox(height: 16),
                                    if (controller.selectedinstallmentType ==
                                            1 ||
                                        controller.selectedinstallmentType == 2)
                                      RSizedBox(
                                        height: 42,
                                        child: ListView.builder(
                                            shrinkWrap: true,
                                            scrollDirection: Axis.horizontal,
                                            itemCount: controller
                                                .installmentDaysRepo
                                                .installmentDays
                                                .length,
                                            itemBuilder: (context, index) {
                                              final day = controller
                                                  .installmentDaysRepo
                                                  .installmentDays[index];
                                              return Padding(
                                                padding:
                                                    REdgeInsets.only(right: 8),
                                                child: InkWell(
                                                  onTap: () => controller
                                                      .addInstallmentDays(
                                                    day: day,
                                                    installmentType: controller
                                                        .installmentTypeRepo
                                                        .installmentType
                                                        .firstWhere(
                                                          (element) =>
                                                              element.id ==
                                                              controller
                                                                  .selectedinstallmentType,
                                                        )
                                                        .name,
                                                  ),
                                                  child: Container(
                                                    height: 42.h,
                                                    width: 42.h,
                                                    alignment: Alignment.center,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: controller
                                                              .selectedDay
                                                              .contains(day)
                                                          ? AcnooAppColors.k09
                                                          : AcnooAppColors
                                                              .kPrimary,
                                                    ),
                                                    child: Text(
                                                      "${day.numericNum}\n${day.shortName}",
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: AcnooTextStyle
                                                          .kSubtitleText
                                                          .copyWith(
                                                        fontFamily: 'Inter',
                                                        fontSize: 14.sp,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: AcnooAppColors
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
                              visible: (controller.drawerSettings['loan']
                                      ?['installment_start_date'] ??
                                  false),
                              child: Container(
                                padding: REdgeInsets.symmetric(
                                    horizontal: 10, vertical: 14),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Installment Start Date',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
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
                                                    .installmentStartDate.text =
                                                DateFormat('dd MMM yyyy')
                                                    .format(value);
                                          }
                                        },
                                      ),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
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
                            dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                            buttonStyleData: AcnooDropdownStyle.buttonStyle,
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
                                      child: Text(mobileBank.name ?? 'N/A'),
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
                            controller:
                                controller.mobileBankTransactionIDController,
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
                            hint: const Text('Select Bank'),
                            decoration: InputDecoration(
                              labelText: 'Bank Account',
                            ),
                            style: AcnooDropdownStyle.textStyle,
                            iconStyleData: AcnooDropdownStyle.iconStyle,
                            dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                            buttonStyleData: AcnooDropdownStyle.buttonStyle,
                            items: [
                              //First Item
                              AcnooDropdownStyle.firstItem<int?>(
                                title: 'Select Bank',
                                actionTitle: '+ Add New',
                                onTap: () async {
                                  controller.selectedBank = null;
                                  await Get.offNamed(
                                    '/bank-accounts',
                                    //Sending blank object to trigger !=null condition on CategoryListView
                                    arguments: {},
                                  )?.then((value) {
                                    controller.selectedBank = value;
                                    controller.update();
                                  });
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
                                      child: Text(mobileBank.name ?? 'N/A'),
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
                            controller: controller.bankTransactionIDController,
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
                          controller: controller.chequeNumberController,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            labelText: 'Cheque No.',
                            hintText: 'Enter Cheque No.',
                          ),
                        ),
                      ),
                    ),

                    //Description & Image
                    Padding(
                      padding: REdgeInsets.fromLTRB(20, 12, 20, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Visibility(
                            visible:
                                (controller.drawerSettings['transaction_header']
                                        ?['description'] ??
                                    false),
                            child: Expanded(
                              flex: 7,
                              child: RSizedBox(
                                height: 72,
                                child: TextFormField(
                                  controller: controller.descriptionController,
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
                            visible:
                                (controller.drawerSettings['transaction_header']
                                        ?['image'] ??
                                    false),
                            child: Row(
                              children: [
                                const RSizedBox(width: 10),
                                InkWell(
                                  onTap: () => showDialog(
                                    context: context,
                                    builder: (context) => AcnooImagePickerPopup(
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
                                ),
                              ],
                            ),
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
