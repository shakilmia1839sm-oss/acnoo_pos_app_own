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
import '../../../sales/add_sales/widgets/added_item_widget.dart';
import '../controllers/add_purchase_controller.dart';
import '../widgets/add_purchase_drawer_settings.dart';

class AddPurchaseView extends StatelessWidget {
  const AddPurchaseView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddPurchaseController>(
      init: AddPurchaseController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          key: controller.scaffoldKey,
          appBar: AppBar(
            title:
                Text(controller.isEditMode ? 'Edit Purchase' : 'Add Purchase'),
            actions: [
              Padding(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: [
                    // AcnooCustomToggle(
                    //   values: ['Credit', 'Cash'],
                    //   onValueChanged: (value) {
                    //     controller.selectedMode.value = value;
                    //     controller.update();
                    //   },
                    // ),
                    const RSizedBox(width: 16),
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
                      onPressed: () {
                        controller.purchaseRepo.items.clear();
                        Get.back();
                      },
                      style: AcnooButtonStyle.kTertiaryButton,
                      child: Text('Cancel'),
                    ),
                  ),
                  const RSizedBox(width: 20),
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        final _isValid = controller.itemState.currentState
                                    ?.validate() ==
                                true &&
                            controller.formKey.currentState?.validate() == true;
                        if (!_isValid) return;

                        if (controller.paidAmount > 0.0) {
                          if (controller.selectedPaymentType.value == null) {
                            return showScaffoldToast(
                              context: context,
                              message: 'Please select a payment type',
                            );
                          } else if (controller.selectedPaymentType.value?.id ==
                              6) {
                            return showScaffoldToast(
                              context: context,
                              message:
                                  "Change payment type if paid amount is greater than 0.",
                            );
                          }
                        }

                        controller.isEditMode
                            ? controller.handleEditPurchase()
                            : controller.handleAddPurchase();
                      },
                      style: AcnooButtonStyle.kPrimaryTextButton,
                      child: Text('Save'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          endDrawer: AddPurchaseDrawerSettings(controller: controller),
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
            child: controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: REdgeInsets.only(bottom: 24),
                    child: Column(
                      children: [
                        Padding(
                          padding: REdgeInsets.all(20),
                          child: Form(
                            key: controller.formKey,
                            child: Column(
                              children: [
                                //Invoice - Date - Time
                                Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        //Invoice Field
                                        /*
                                        Expanded(
                                          child: FormField(
                                            enabled: !controller.isEditMode,
                                            validator: (value) {
                                              if (controller.invoiceNoController
                                                  .text.isEmpty) {
                                                return "Please Enter Invoice";
                                              }
                                              return null;
                                            },
                                            builder: (field) {
                                              return Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  ObxValue(
                                                    (prefix) => InputDecorator(
                                                      decoration:
                                                          InputDecoration(
                                                        label: Text(
                                                          "Invoice No*",
                                                          style: field.hasError
                                                              ? Theme.of(
                                                                      context)
                                                                  .inputDecorationTheme
                                                                  .floatingLabelStyle
                                                                  ?.copyWith(
                                                                    color:
                                                                        AcnooAppColors
                                                                            .k06,
                                                                  )
                                                              : null,
                                                        ),
                                                        enabledBorder: field
                                                                .hasError
                                                            ? OutlineInputBorder(
                                                                borderSide:
                                                                    BorderSide(
                                                                  color: Colors
                                                                      .red,
                                                                ),
                                                              )
                                                            : null,
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          prefix.value == null
                                                              ? SizedBox
                                                                  .shrink()
                                                              : Text(
                                                                  prefix.value!,
                                                                  style: Theme.of(
                                                                          context)
                                                                      .textTheme
                                                                      .titleMedium,
                                                                ),
                                                          Flexible(
                                                            child: TextField(
                                                              controller: controller
                                                                  .invoiceNoController,
                                                              decoration:
                                                                  AcnooInputDecoration
                                                                      .kUnstyledTextField
                                                                      .copyWith(
                                                                enabledBorder:
                                                                    InputBorder
                                                                        .none,
                                                                focusedBorder:
                                                                    InputBorder
                                                                        .none,
                                                                errorBorder:
                                                                    InputBorder
                                                                        .none,
                                                                disabledBorder:
                                                                    InputBorder
                                                                        .none,
                                                                focusedErrorBorder:
                                                                    InputBorder
                                                                        .none,
                                                              ),
                                                              onChanged: (_) =>
                                                                  field.reset(),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ).marginOnly(right: 10),
                                                    controller.invoicePrefix,
                                                  ),

                                                  // Error Text
                                                  if (field.errorText != null)
                                                    Text(
                                                      field.errorText!,
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodySmall
                                                          ?.copyWith(
                                                            color:
                                                                AcnooAppColors
                                                                    .k06,
                                                          ),
                                                    ).marginOnly(
                                                      top: 4.h,
                                                      left: 10.w,
                                                    )
                                                ],
                                              );
                                            },
                                          ),
                                        ),
                                        */
                                        Expanded(
                                          child: TextFormField(
                                            controller:
                                                controller.invoiceNoController,
                                            keyboardType: TextInputType.text,
                                            decoration: InputDecoration(
                                              labelText: "Invoice No*",
                                              hintText: 'Enter Invoice',
                                            ),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return "Please enter invoice number";
                                              }
                                              return null;
                                            },
                                          ).marginOnly(right: 10),
                                        ),
                                        //Date Field
                                        Expanded(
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

                                        //Time Field
                                        Visibility(
                                          visible: controller.drawerSettings[
                                              'transaction_header']!['time']!,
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
                                            ).marginOnly(left: 10),
                                          ),
                                        )
                                      ],
                                    ),
                                    const RSizedBox(height: 16),
                                  ],
                                ),

                                //Party Selection
                                Column(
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
                                      (supplierList) =>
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
                                            )
                                                ?.then((_) => controller
                                                    .updateSupplierList())
                                                .then(
                                                  (_) => controller.update(),
                                                );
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
                                              )
                                                  ?.then((_) => controller
                                                      .updateSupplierList())
                                                  .then(
                                                    (_) => controller.update(),
                                                  );
                                            },
                                          ),

                                          // Other Suppliers
                                          ...List.generate(
                                            supplierList.length,
                                            (index) {
                                              final _sCustomer = controller
                                                  .supplierList[index];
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
                                          final _filteredList = controller
                                              .handleSearch(query: query);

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
                                      controller.supplierList,
                                    ).marginOnly(bottom: 20),
                                  ],
                                ),

                                /*
                                DropdownButtonFormField2(
                                  hint: Text('Select Warehouse'),
                                  decoration:
                                      InputDecoration(labelText: 'Warehouse'),
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 16.sp,
                                    color: AcnooAppColors.k02,
                                  ),
                                  iconStyleData: IconStyleData(
                                      icon: Icon(UniconsLine.angle_down)),
                                  dropdownStyleData: DropdownStyleData(
                                    width: 366.w,
                                    maxHeight: 300.h,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                  ),
                                  items: [
                                    //First Item
                                    DropdownMenuItem(
                                      enabled: false,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Select Warehouse',
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 14.spMax,
                                              color: AcnooAppColors.k03,
                                            ),
                                          ),
                                          Text.rich(
                                            TextSpan(
                                              text: '+ Add New',
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                fontSize: 14.spMax,
                                                color: AcnooAppColors.kPrimary,
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () async {
                                                  controller.selectedWarehouse
                                                      .value = null;
                                                  controller.update();
                                                  await Get.offNamed(
                                                    '/warehouse-list',
                                                    //Sending blank object to trigger !=null condition on CategoryListView
                                                    arguments: {},
                                                  )?.then(
                                                    (value) {
                                                      controller
                                                          .selectedWarehouse(
                                                        controller.warehouseRepo
                                                            .warehouseList
                                                            .firstWhere(
                                                          (element) =>
                                                              element.id ==
                                                              value,
                                                        ),
                                                      );
                                                      controller.update();
                                                    },
                                                  );
                                                },
                                            ),
                                          )
                                        ],
                                      ),
                                    ),

                                    //warehouse list
                                    ...List.generate(
                                      controller
                                          .warehouseRepo.warehouseList.length,
                                      (index) => DropdownMenuItem(
                                        child: Text(controller.warehouseRepo
                                                .warehouseList[index].name ??
                                            'N/A'),
                                        value: controller
                                            .warehouseRepo.warehouseList[index],
                                      ),
                                    )
                                  ],
                                  value: controller.selectedWarehouse.value,
                                  onChanged: (value) {
                                    controller.selectedWarehouse(value);
                                    controller.update();
                                  },
                                ),
                                */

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
                                                  onTap: () => toggleFunction(
                                                      animated: true),
                                                  child: Container(
                                                    padding:
                                                        REdgeInsets.symmetric(
                                                            horizontal: 12,
                                                            vertical: 10),
                                                    margin: REdgeInsets.all(6),
                                                    decoration: ShapeDecoration(
                                                      color: Color(0xffEEF3FF),
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(4),
                                                      ),
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        Icon(isExpanded
                                                            ? UniconsLine
                                                                .angle_up
                                                            : UniconsLine
                                                                .angle_down),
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
                                                content:
                                                    controller.selectedProducts
                                                            .isEmpty
                                                        ? Container(
                                                            height: 100.h,
                                                            alignment: Alignment
                                                                .center,
                                                            child: Text(
                                                                'No item added yet!'),
                                                          )
                                                        : ListView.builder(
                                                            physics:
                                                                const NeverScrollableScrollPhysics(),
                                                            shrinkWrap: true,
                                                            addAutomaticKeepAlives:
                                                                false,
                                                            itemCount: controller
                                                                .selectedProducts
                                                                .length,
                                                            itemBuilder:
                                                                (context,
                                                                    index) {
                                                              final product =
                                                                  controller
                                                                          .selectedProducts[
                                                                      index];

                                                              final _variation =
                                                                  [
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
                                                                padding:
                                                                    REdgeInsets
                                                                        .only(
                                                                  top:
                                                                      index == 0
                                                                          ? 12
                                                                          : 0,
                                                                  bottom: index +
                                                                              1 ==
                                                                          controller
                                                                              .selectedProducts
                                                                              .length
                                                                      ? 0
                                                                      : 4,
                                                                ),
                                                                child: Slidable(
                                                                  key: ValueKey(
                                                                    product
                                                                        .hashCode,
                                                                  ),
                                                                  child:
                                                                      AddedItemWidget(
                                                                    onTap: () async =>
                                                                        await Get
                                                                            .toNamed(
                                                                      '/add-items',
                                                                      arguments: {
                                                                        "fromPurchase":
                                                                            true,
                                                                        "isEditMode":
                                                                            true,
                                                                        "item":
                                                                            product,
                                                                        "index":
                                                                            index,
                                                                      },
                                                                    )?.then(
                                                                      (value) {
                                                                        controller
                                                                            .handleUpdatingValues(
                                                                          receivedAmount: controller
                                                                              .receivedAmountController
                                                                              .text,
                                                                        );
                                                                        controller
                                                                            .update();
                                                                      },
                                                                    ),
                                                                    warehouseName:
                                                                        product
                                                                            .warehouseName,
                                                                    variation:
                                                                        _variation,
                                                                    serialNo:
                                                                        index +
                                                                            1,
                                                                    productName:
                                                                        product
                                                                            .productName,
                                                                    freeQty: product
                                                                        .freeQuantity
                                                                        .toInt(),
                                                                    productUnit:
                                                                        product
                                                                            .unit
                                                                            ?.name,
                                                                    salePrice:
                                                                        product
                                                                            .purchasePrice,
                                                                    selectedQty: product
                                                                        .quantity
                                                                        .toInt(),
                                                                    discount:
                                                                        product.discount ??
                                                                            0,
                                                                    discountInPercent:
                                                                        product.discountInPercent ??
                                                                            0,
                                                                    showItemName:
                                                                        true,
                                                                    showItemQty:
                                                                        true,
                                                                    showItemPrice:
                                                                        controller
                                                                            .drawerSettings['item_info']!['sale_price']!,
                                                                    showFreeQty:
                                                                        controller
                                                                            .drawerSettings['item_info']!['free_quantity']!,
                                                                    showItemDiscount:
                                                                        controller
                                                                            .drawerSettings['item_info']!['discount']!,
                                                                    showItemTax:
                                                                        controller
                                                                            .drawerSettings['item_info']!['tax']!,
                                                                  ),
                                                                  direction: Axis
                                                                      .horizontal,
                                                                  endActionPane:
                                                                      ActionPane(
                                                                    motion:
                                                                        ScrollMotion(),
                                                                    extentRatio:
                                                                        0.18.w,
                                                                    children: [
                                                                      IconButton(
                                                                        onPressed:
                                                                            () {
                                                                          controller
                                                                              .purchaseRepo
                                                                              .items
                                                                              .remove(product);
                                                                          controller
                                                                              .update();
                                                                        },
                                                                        icon:
                                                                            Icon(
                                                                          IconlyBold
                                                                              .delete,
                                                                          color:
                                                                              AcnooAppColors.k06,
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
                                          visible:
                                              controller.discountAmount > 0,
                                          child: Text.rich(
                                            TextSpan(
                                              text: 'Total Disc: ',
                                              children: [
                                                TextSpan(
                                                  text:
                                                      '${AcnooUtils.businessCurrency}${controller.discountAmount.addCommaSeparator}',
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
                                    const RSizedBox(height: 12),

                                    Visibility(
                                      visible: controller
                                          .purchaseRepo.items.isNotEmpty,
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
                                                        '${AcnooUtils.businessCurrency}${controller.subtotalAmount.addCommaSeparator}',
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
                                    const RSizedBox(height: 16),

                                    //Add New Item Button
                                    GestureDetector(
                                      onTap: () async => await Get.toNamed(
                                          '/add-items',
                                          arguments: {
                                            "fromPurchase": true,
                                            "warehouseId": controller
                                                .selectedProducts
                                                .lastOrNull
                                                ?.warehouseId,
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
                                      strokeAlign:
                                          BorderSide.strokeAlignOutside,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      //Tax & Discount
                                      Visibility(
                                        visible: controller.drawerSettings[
                                                    'taxes_discount_total']![
                                                'discount']! ||
                                            controller.drawerSettings[
                                                    'taxes_discount_total']![
                                                'vat']!,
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
                                                  // VAT Amount
                                                  Visibility(
                                                    visible: controller
                                                                .drawerSettings[
                                                            'taxes_discount_total']![
                                                        'vat']!,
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
                                                                  subTotal:
                                                                      controller
                                                                          .subtotalAmount,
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
                                                              inputFormatters: [
                                                                AcnooInputNumberFormatter
                                                                    .percentSeparator,
                                                              ],
                                                              onTap: () =>
                                                                  AcnooUtils
                                                                      .clearIfZero(
                                                                controller
                                                                    .vatInPercentController,
                                                              ),
                                                            ),
                                                            const RSizedBox(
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
                                                                  subTotal:
                                                                      controller
                                                                          .subtotalAmount,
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
                                                              inputFormatters: [
                                                                AcnooInputNumberFormatter
                                                                    .commaSeparator
                                                              ],
                                                              onTap: () =>
                                                                  AcnooUtils
                                                                      .clearIfZero(
                                                                controller
                                                                    .vatInCashController,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ],
                                                    ).marginOnly(bottom: 12),
                                                  ),

                                                  //Discount
                                                  Visibility(
                                                    visible: controller
                                                                .drawerSettings[
                                                            'taxes_discount_total']![
                                                        'discount']!,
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
                                                              inputFormatters: [
                                                                AcnooInputNumberFormatter
                                                                    .percentSeparator,
                                                              ],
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
                                                                  receivedAmount:
                                                                      controller
                                                                          .receivedAmountController
                                                                          .text,
                                                                  isPercentDiscount:
                                                                      true,
                                                                );

                                                                controller
                                                                    .update();
                                                              },
                                                            ),
                                                            const RSizedBox(
                                                              width: 10,
                                                            ),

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
                                                                  receivedAmount:
                                                                      controller
                                                                          .receivedAmountController
                                                                          .text,
                                                                );
                                                                controller
                                                                    .update();
                                                              },
                                                              inputFormatters: [
                                                                AcnooInputNumberFormatter
                                                                    .commaSeparator,
                                                              ],
                                                              onTap: () => AcnooUtils
                                                                  .clearIfZero(
                                                                      controller
                                                                          .discountInCashController),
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
                                        padding: REdgeInsets.fromLTRB(
                                          10,
                                          12,
                                          10,
                                          16,
                                        ),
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
                                                      "${AcnooUtils.businessCurrency}${controller.grandTotal.addCommaSeparator}",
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
                                            const RSizedBox(height: 16),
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
                                                      child: Obx(() => Checkbox(
                                                            value: controller
                                                                .isReceived
                                                                .value,
                                                            onChanged: (value) {
                                                              if (value !=
                                                                      null &&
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
                                                                        .toString();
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

                                                              if ((value ??
                                                                      false) &&
                                                                  controller
                                                                          .selectedPaymentType
                                                                          .value
                                                                          ?.id ==
                                                                      6) {
                                                                controller
                                                                    .selectedPaymentType
                                                                    .value = null;
                                                              }

                                                              controller
                                                                  .update();
                                                            },
                                                          )),
                                                    ),
                                                    const RSizedBox(width: 12),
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
                                                          .commaSeparator
                                                    ],
                                                    decoration:
                                                        AcnooInputDecoration
                                                            .kUnstyledTextField
                                                            .copyWith(
                                                      hintText:
                                                          '${AcnooUtils.businessCurrency}0',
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

                                                      if (_received > 0 &&
                                                          controller
                                                                  .selectedPaymentType
                                                                  .value
                                                                  ?.id ==
                                                              6) {
                                                        controller
                                                            .selectedPaymentType
                                                            .value = null;
                                                      }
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
                                                    // validator: (value) {
                                                    //   if (value == null ||
                                                    //       value.isEmpty) {
                                                    //     return "Please enter amount";
                                                    //   }
                                                    //   return null;
                                                    // },
                                                    onTap: () => AcnooUtils
                                                        .clearIfZero(controller
                                                            .receivedAmountController),
                                                  ),
                                                )
                                              ],
                                            ),
                                            const RSizedBox(height: 16),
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
                                                      color: Color(
                                                        0xff1a1a1a,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    '${AcnooUtils.businessCurrency}${num.tryParse(controller.dueAmount.abs().toStringAsFixed(2))?.addCommaSeparator ?? 0}',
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

                                // Due Date
                                Visibility(
                                  visible:
                                      controller.selectedPaymentType != 5 &&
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
                                ),
                              ],
                            ),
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
                                  const RSizedBox(width: 6),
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
                                        controller.selectedPaymentType.value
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
                                    .where((element) => element.name != "Loan")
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
                              ),
                            ],
                          ),
                        ),
                        const RSizedBox(height: 12),

                        //Loan Facilities
                        Visibility(
                          visible: controller.selectedPaymentType.value?.name ==
                              'Loan',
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
                                        '${AcnooUtils.businessCurrency}4000.00',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      )
                                    ],
                                  ),
                                ),

                                /*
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
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Text(
                                              '\$4400',
                                              style: AcnooTextStyle
                                                  .kSubtitleText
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
                                                      fontWeight:
                                                          FontWeight.w500,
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
                                /*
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
                                                  DropdownStyleData(
                                                      width: 110.w),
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
                                                              controller.weekday
                                                                  .length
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
                                                      fontWeight:
                                                          FontWeight.w500,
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
                              */

                                */
                              ],
                            ),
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

                        //Description & Image
                        Visibility(
                          visible: controller.selectedPaymentType.value?.name ==
                              'Cheque',
                          child: Padding(
                            padding: REdgeInsets.fromLTRB(20, 12, 20, 0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Visibility(
                                  visible: controller.drawerSettings[
                                      'transaction_header']!['description']!,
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
                                  visible: controller.drawerSettings[
                                      'transaction_header']!['image']!,
                                  child: Row(
                                    children: [
                                      const RSizedBox(width: 10),
                                      Container(
                                        padding: REdgeInsets.all(22),
                                        decoration: BoxDecoration(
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
    );
  }
}
