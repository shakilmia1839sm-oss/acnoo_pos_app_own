import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/products/products/transactionable_product_model.dart'
    as tpm;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../sales/add_items/widgets/serial_no_popup.dart';
import '../../../sales/add_sales/widgets/added_item_widget.dart';
import '../controllers/add_sale_return_controller.dart';

class AddSaleReturnView extends StatelessWidget {
  const AddSaleReturnView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddSaleReturnController>(
      init: AddSaleReturnController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          // final _size = constraints.biggest;

          return GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              appBar: AppBar(
                title: Text(
                  controller.isEditMode ? LangKeys.editReturn.tr : LangKeys.saleReturn.tr,
                ),
              ),

              //Action Buttons
              bottomNavigationBar: Container(
                color: AcnooAppColors.kWhite,
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => Get.back(closeOverlays: true),
                        style: AcnooButtonStyle.kTertiaryButton,
                        child:  Text(LangKeys.cancel.tr),
                      ),
                    ),
                    const RSizedBox(width: 20),
                    Expanded(
                      child: TextButton(
                        onPressed: () {
                          final _hasSelectedQty = controller.addedItems
                              .any((element) => element.quantity > 0);

                          if (!_hasSelectedQty) {
                            showScaffoldToast(
                              context: Get.context!,
                              message: LangKeys.returnQuantityCannotBeZero.tr,
                            );
                            return;
                          }

                          if (controller.formkey.currentState!.validate()) {
                            if (controller.isEditMode) {
                              controller.handleEditReturnSale();
                            } else {
                              controller.handleAddReturnSale();
                            }
                          }
                        },
                        style: AcnooButtonStyle.kPrimaryTextButton,
                        child:  Text(LangKeys.save.tr),
                      ),
                    ),
                  ],
                ),
              ),

              body: AcnooScaffoldContainer(
                child: SingleChildScrollView(
                  child: Form(
                    key: controller.formkey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Return Basic Info
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Invoice Header
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Invoice Number
                                Expanded(
                                  child: TextFormField(
                                    controller:
                                        controller.invoiceNumberController,
                                    enabled: false,
                                    decoration:  InputDecoration(
                                      labelText: LangKeys.invoiceNo.tr,
                                      hintText: LangKeys.enterInvoice.tr,
                                    ),
                                  ),
                                ),
                                const RSizedBox(width: 16),

                                // Return Date
                                Expanded(
                                  child: TextFormField(
                                    controller: controller.dateController,
                                    readOnly: true,
                                    decoration:  InputDecoration(
                                      labelText: LangKeys.enterCategoryName,
                                      hintText:  LangKeys.selectDate.tr,
                                    ),
                                    onTap: () => showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      firstDate: DateTime(2020),
                                      lastDate: DateTime.now(),
                                    ).then((value) {
                                      if (value != null) {
                                        controller.dateController.text =
                                            DateFormat("dd/MM/yyyy").format(
                                          value,
                                        );
                                      }
                                    }),
                                  ),
                                ),
                              ],
                            ),
                            const RSizedBox(height: 12),

                            // Party Balance
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text.rich(
                                TextSpan(
                                  text: '${LangKeys.partyBalance.tr}: ',
                                  children: [
                                    TextSpan(
                                      text:
                                          "${AcnooUtils.businessCurrency}${controller.invoiceParty?.balance?.addCommaSeparator ?? '0'}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w500,
                                            color: (controller.invoiceParty
                                                            ?.balance ??
                                                        0) <=
                                                    0
                                                ? AcnooAppColors.k05
                                                : AcnooAppColors.k09,
                                          ),
                                    )
                                  ],
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: AcnooAppColors.kParagraphColor,
                                      ),
                                ),
                              ),
                            ),

                            // Party Name Field
                            TextFormField(
                              enabled: false,
                              controller: controller.partyNameController,
                              decoration: InputDecoration(
                                labelText: '${LangKeys.parties.tr}*',
                                hintText: LangKeys.enterPartyName.tr,
                              ),
                            ),
                            const RSizedBox(height: 20),

                            // Invoice Items
                            Container(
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
                                          LangKeys.itemAdded.tr,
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
                                    addAutomaticKeepAlives: false,
                                    primary: false,
                                    itemCount: addedItems.length,
                                    itemBuilder: (context, index) {
                                      final _item = addedItems[index];

                                      final _variation = [
                                        _item.variation?.firstOrNull?.color
                                            ?.name,
                                        _item
                                            .variation?.firstOrNull?.size?.name,
                                        _item.variation?.firstOrNull?.weight
                                            ?.name,
                                        _item.variation?.firstOrNull?.capacity
                                            ?.name,
                                        _item
                                            .variation?.firstOrNull?.type?.name,
                                      ];
                                      return Padding(
                                        padding: REdgeInsets.only(
                                          top: index == 0 ? 12 : 0,
                                          bottom: index + 1 ==
                                                  controller.addedItems.length
                                              ? 0
                                              : 4,
                                        ),
                                        child: AddedItemWidget(
                                          key: ValueKey(_item.hashCode),
                                          serialNo: index + 1,
                                          productName: _item.productName,
                                          salePrice: switch (controller
                                              .invoiceParty?.partyType) {
                                            "2" => _item.dealerPrice,
                                            "3" => _item.salePrice,
                                            "4" => _item.wholesalePrice,
                                            _ => _item.salePrice,
                                          },
                                          variation: _variation,
                                          selectedQty:
                                              _item.productQuantity ?? 0,
                                          hasSerialNo:
                                              _item.serialNo?.isNotEmpty ??
                                                  true,
                                          productUnit: _item.unit?.name,
                                          freeQty: _item.freeQuantity.toInt(),
                                          discount:
                                              _item.discountInPercent ?? 0,
                                          discountInPercent:
                                              _item.discountInPercent ?? 0,
                                          onSuffixTap: (value) {
                                            FocusScope.of(context).unfocus();
                                            addedItems[index].quantity = value;
                                            controller.update();
                                          },
                                          onPrefixTap: (value) {
                                            FocusScope.of(context).unfocus();
                                            addedItems[index].quantity = value;
                                            controller.update();
                                          },
                                          returnQTY: _item.quantity.toInt(),
                                          onReturnChange: (qty) {
                                            _item.quantity = qty;
                                          },
                                          onSerialTap: () async =>
                                              await _getSerialPopup(
                                            context,
                                            controller,
                                            returnItem: _item,
                                          ),
                                          showItemName: true,
                                          showItemPrice: true,
                                          showItemQty: true,
                                          showFreeQty: false,
                                          showItemDiscount: true,
                                          showItemTax: true,
                                          fromReturn: true,
                                        ),
                                      );
                                    },
                                  ),
                                  controller.addedItems,
                                ),
                              ),
                            ),
                            const RSizedBox(height: 12),

                            // Total Return Quantity & Return Subtotal
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Return Quantity
                                Flexible(
                                  child: Text.rich(
                                    TextSpan(
                                      text: '${LangKeys.totalQty.tr}: ',
                                      children: [
                                        TextSpan(
                                          text: controller
                                              .calculateQuantity()
                                              .addCommaSeparator,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                color: AcnooAppColors.k02,
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ],
                                    ),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: AcnooAppColors.kParagraphColor,
                                        ),
                                  ),
                                ),

                                // Return Subtotal
                                Flexible(
                                  child: Text.rich(
                                    TextSpan(
                                      text: '${LangKeys.subtotal.tr}: ',
                                      children: [
                                        TextSpan(
                                          text:
                                              "${AcnooUtils.businessCurrency}${controller.calculateReturnTotal().addCommaSeparator}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                color: AcnooAppColors.k02,
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ],
                                    ),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: AcnooAppColors.kParagraphColor,
                                        ),
                                  ),
                                )
                              ],
                            ),
                            const RSizedBox(height: 20),

                            // Calculation Overview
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
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          LangKeys.invoiceTotal.tr,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          "${AcnooUtils.businessCurrency}${controller.invoiceTotalAmount.value.addCommaSeparator}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      )
                                    ],
                                  ),
                                  const RSizedBox(height: 6),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          LangKeys.invoiceDue.tr,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          "${AcnooUtils.businessCurrency}${controller.invoiceDueAmount.value.addCommaSeparator}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      )
                                    ],
                                  ),
                                  const RSizedBox(height: 6),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          LangKeys.invoicePaid.tr,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          "${AcnooUtils.businessCurrency}${controller.invoicePaidAmount.value.addCommaSeparator}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ).marginAll(20.h),
                        const RSizedBox(height: 24),

                        // Return payment type
                        Container(
                          padding: REdgeInsets.symmetric(horizontal: 20),
                          decoration: const BoxDecoration(
                            border: Border.symmetric(
                              horizontal: BorderSide(
                                color: AcnooAppColors.kLine,
                              ),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text.rich(
                                TextSpan(
                                  text: '${LangKeys.paymentBy.tr} ',
                                  children: [
                                    WidgetSpan(
                                      child: Icon(
                                        IconlyBold.wallet,
                                        size: 20.sp,
                                        color: AcnooAppColors.kPrimary,
                                      ),
                                    ),
                                  ],
                                ),
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              ObxValue(
                                (selectedPayment) => DropdownButton2<String>(
                                  underline: SizedBox.shrink(),
                                  customButton: _buildPaymentByDropdownButton(
                                    context,
                                    selectedPayment.value,
                                  ),
                                  dropdownStyleData: DropdownStyleData(
                                    width: 135,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  value: selectedPayment.value,
                                  items: [
                                    ...[
                                      "cash",
                                      "wallet",
                                      "due-cash",
                                      "due-wallet"
                                    ].map<DropdownMenuItem<String>>(
                                      (e) => DropdownMenuItem(
                                        child: Text(
                                          e.split('-').join(' ').toTitleCase,
                                        ),
                                        value: e,
                                      ),
                                    )
                                  ],
                                  onChanged: (value) => selectedPayment(value),
                                ),
                                controller.selectedPayment,
                              ).marginSymmetric(vertical: 10.h)
                            ],
                          ),
                        ),
                        const RSizedBox(height: 24),

                        // Image & Note
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 10,
                              child: TextFormField(
                                controller: controller.descriptionController,
                                maxLines: 2,
                                decoration: InputDecoration(
                                  labelText: LangKeys.description.tr,
                                  hintText: LangKeys.addNote.tr,
                                ),
                              ),
                            ),
                            const RSizedBox(width: 10),
                            Flexible(
                              flex: 2,
                              child: InkWell(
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
                            )
                          ],
                        ).marginSymmetric(horizontal: 20.h),
                        const RSizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<int> _getSerialPopup(
    BuildContext context,
    AddSaleReturnController controller, {
    required tpm.TransactionableProduct returnItem,
  }) async {
    final _selectedSL = <String>[
      ...(returnItem.selectedSerialNo ?? []),
      ...(returnItem.selectedfreeSerialNo ?? []),
    ];

    final _slResult = await showDialog(
      context: context,
      builder: (popupContext) => SaleProductSerialNoPopup(
        productName: returnItem.productName,
        availableSerials: returnItem.serialNo ?? [],
        selectedSerials: _selectedSL,
        freeSerials: returnItem.freeSerialNo,
        isEditMode: true,
        onSave: (updatedSL) => returnItem.selectedSerialNo = updatedSL,
      ),
    );

    if (_slResult != null && _slResult is int) {
      returnItem.quantity = _slResult;
      controller.update();
      return _slResult;
    }

    return 0;
  }

  Widget _buildPaymentByDropdownButton(
    BuildContext context,
    String selectedValue,
  ) {
    return Container(
      padding: REdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(
          color: AcnooAppColors.kLine,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Text(
            selectedValue.split('-').join(' ').toTitleCase,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.normal,
                ),
          ),
          const RSizedBox(width: 6),
          Icon(
            UniconsLine.angle_down,
            size: 20.sp,
            color: AcnooAppColors.k02,
          ),
        ],
      ),
    );
  }
}
