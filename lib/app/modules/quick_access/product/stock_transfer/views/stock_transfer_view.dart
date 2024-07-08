import 'package:flutter/material.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/products/products/transactionable_product_model.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../sales/add_sales/widgets/added_item_widget.dart';
import '../controllers/stock_transfer_controller.dart';
import '../widgets/_item_selector.dart';

class StockTransferView extends StatelessWidget {
  const StockTransferView({super.key});
  @override
  Widget build(BuildContext context) {
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<StockTransferController>(
      init: StockTransferController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: AppBar(title: const Text('Stock Transfer')),

          //Action Buttons
          bottomNavigationBar: Container(
            color: AcnooAppColors.kWhite,
            padding: REdgeInsets.symmetric(
              horizontal: _screenXPadding,
              vertical: _screenYPadding,
            ),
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
                        if (controller.isEditMode) {
                          controller.handleEditingStockTransfer();
                        } else {
                          controller.handleAddingStockTransfer();
                        }
                      }
                    },
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text('Save'),
                  ),
                ),
              ],
            ),
          ),

          body: AcnooScaffoldContainer(
            child: SingleChildScrollView(
              padding: REdgeInsets.symmetric(
                horizontal: _screenXPadding,
                vertical: _screenYPadding,
              ),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    // Invoice Header
                    Row(
                      children: [
                        // Invoice Field
                        Expanded(
                          child: TextFormField(
                            controller: controller.invoiceController,
                            readOnly: true,
                            decoration: const InputDecoration(
                              labelText: 'Invoice No',
                              hintText: 'Enter Invoice',
                            ),
                          ),
                        ),
                        const RSizedBox(width: 16),

                        // Date Field
                        Expanded(
                          child: TextFormField(
                            controller: controller.dateController,
                            readOnly: true,
                            decoration: const InputDecoration(
                              labelText: 'Date',
                              hintText: 'Select Date',
                            ),
                            onTap: () => showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2021),
                              lastDate: DateTime.now(),
                            ).then(
                              (value) => value == null
                                  ? null
                                  : controller.dateController.text =
                                      DateFormat('dd/MM/yyyy').format(value),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const RSizedBox(height: 24),

                    // Warehouse Selection Fields

                    // From Warehouse
                    ObxValue(
                      (fromWarehouse) => DropdownButtonFormField2<int?>(
                        hint: Text('Select Warehouse'),
                        decoration:
                            InputDecoration(labelText: 'From Warehouse'),
                        style: AcnooDropdownStyle.textStyle,
                        iconStyleData: AcnooDropdownStyle.iconStyle,
                        buttonStyleData: AcnooDropdownStyle.buttonStyle,
                        dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                        menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
                        value: fromWarehouse.value,
                        items: [
                          //First Item
                          AcnooDropdownStyle.firstItem<int?>(
                            title: 'Select Warehouse',
                            actionTitle: '+ Add New',
                            value: -1,
                            onTap: () async {
                              fromWarehouse.value = null;
                              await Get.offNamed(
                                '/warehouse-list',
                                //Sending blank object to trigger !=null condition on CategoryListView
                                arguments: {},
                              )?.then(
                                (value) {
                                  fromWarehouse.value = value;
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
                            (index) {
                              final _warehouse =
                                  controller.warehouseRepo.warehouseList[index];
                              return DropdownMenuItem<int?>(
                                child: Text(_warehouse.name ?? 'N/A'),
                                value: _warehouse.id,
                              );
                            },
                          ),
                        ],
                        onChanged: (value) {
                          if (fromWarehouse.value != value) {
                            controller.selectedProducts.clear();
                          }
                          fromWarehouse.value = value;
                        },
                        validator: (value) {
                          if (value == controller.selectedToWarehouse.value) {
                            return "Both warehouse cannot be the same";
                          }
                          return null;
                        },
                      ),
                      controller.selectedFromWarehouse,
                    ),
                    const RSizedBox(height: 24),

                    // To Warehouse
                    ObxValue(
                      (toWarehouse) => DropdownButtonFormField2<int?>(
                        hint: Text('Select Warehouse'),
                        decoration: InputDecoration(labelText: 'To Warehouse'),
                        style: AcnooDropdownStyle.textStyle,
                        iconStyleData: AcnooDropdownStyle.iconStyle,
                        buttonStyleData: AcnooDropdownStyle.buttonStyle,
                        dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                        menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
                        value: toWarehouse.value,
                        items: [
                          //First Item
                          AcnooDropdownStyle.firstItem<int?>(
                            title: 'Select Warehouse',
                            actionTitle: '+ Add New',
                            value: -1,
                            onTap: () async {
                              toWarehouse.value = null;
                              await Get.offNamed(
                                '/warehouse-list',
                                //Sending blank object to trigger !=null condition on CategoryListView
                                arguments: {},
                              )?.then(
                                (value) {
                                  toWarehouse.value = value;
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
                            (index) {
                              final _warehouse =
                                  controller.warehouseRepo.warehouseList[index];
                              return DropdownMenuItem<int?>(
                                child: Text(_warehouse.name ?? 'N/A'),
                                value: _warehouse.id,
                              );
                            },
                          ),
                        ],
                        onChanged: (value) => toWarehouse.value = value,
                        validator: (value) {
                          if (value == controller.selectedFromWarehouse.value) {
                            return "Both warehouse cannot be the same";
                          }
                          return null;
                        },
                      ),
                      controller.selectedToWarehouse,
                    ),
                    const RSizedBox(height: 24),

                    // Added Items
                    Column(
                      children: [
                        FormField<List<TransactionableProduct>>(
                          key: controller.itemState,
                          initialValue: controller.selectedProducts,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Item cannot be empty';
                            }
                            return null;
                          },
                          builder: (field) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(
                                      color: field.hasError
                                          ? AcnooAppColors.k06
                                          : AcnooAppColors.kLine,
                                    ),
                                  ),
                                  child: ExpansionWidget(
                                    initiallyExpanded: true,
                                    titleBuilder: (animationValue, easeInValue,
                                            isExpanded, toggleFunction) =>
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
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    content: controller.selectedProducts.isEmpty
                                        ? Container(
                                            height: 100.h,
                                            alignment: Alignment.center,
                                            child: Text('No item added yet!'),
                                          )
                                        : ListView.builder(
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            addAutomaticKeepAlives: false,
                                            itemCount: controller
                                                .selectedProducts.length,
                                            itemBuilder: (context, index) {
                                              final product = controller
                                                  .selectedProducts[index];

                                              final _variation = [
                                                product.variation?.firstOrNull
                                                    ?.color?.name,
                                                product.variation?.firstOrNull
                                                    ?.size?.name,
                                                product.variation?.firstOrNull
                                                    ?.weight?.name,
                                                product.variation?.firstOrNull
                                                    ?.capacity?.name,
                                                product.variation?.firstOrNull
                                                    ?.type?.name,
                                              ];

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
                                                  key: ValueKey(
                                                    product.hashCode,
                                                  ),
                                                  child: AddedItemWidget(
                                                    onTap: () async {
                                                      await Get.to(
                                                        () => ItemSelector(
                                                          warehouseId: controller
                                                              .selectedFromWarehouse
                                                              .value,
                                                          addedList: controller
                                                              .selectedProducts,
                                                          isEditMode: true,
                                                          editValue: product,
                                                        ),
                                                      )?.then((value) {
                                                        if (value == null ||
                                                            value
                                                                is! TransactionableProduct) {
                                                          return;
                                                        }

                                                        final _pIndex =
                                                            controller
                                                                .selectedProducts
                                                                .indexWhere(
                                                          (element) =>
                                                              element
                                                                  .stockCode ==
                                                              value.stockCode,
                                                        );
                                                        controller
                                                                .selectedProducts[
                                                            _pIndex] = value;

                                                        controller.update();
                                                      });
                                                    },
                                                    warehouseName:
                                                        product.warehouseName,
                                                    variation: _variation,
                                                    serialNo: index + 1,
                                                    productName:
                                                        product.productName,
                                                    freeQty: product
                                                        .freeQuantity
                                                        .toInt(),
                                                    productUnit:
                                                        product.unit?.name,
                                                    salePrice:
                                                        product.purchasePrice,
                                                    selectedQty: product
                                                        .quantity
                                                        .toInt(),
                                                    discount:
                                                        product.discount ?? 0,
                                                    discountInPercent: product
                                                            .discountInPercent ??
                                                        0,
                                                    showItemName: true,
                                                    showItemQty: true,
                                                    showItemPrice: true,
                                                    showFreeQty: true,
                                                    showItemDiscount: false,
                                                    showItemTax: false,
                                                  ),
                                                  direction: Axis.horizontal,
                                                  endActionPane: ActionPane(
                                                    motion: ScrollMotion(),
                                                    extentRatio: 0.18.w,
                                                    children: [
                                                      IconButton(
                                                        onPressed: () {
                                                          controller
                                                              .selectedProducts
                                                              .removeWhere(
                                                            (element) =>
                                                                element
                                                                    .stockCode ==
                                                                product
                                                                    .stockCode,
                                                          );
                                                          controller.update();
                                                        },
                                                        icon: Icon(
                                                          IconlyBold.delete,
                                                          color: AcnooAppColors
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
                        const RSizedBox(height: 16),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Total Items
                            Flexible(
                              child: Text.rich(
                                TextSpan(
                                  text: 'Total Items : ',
                                  children: [
                                    TextSpan(
                                      text: controller.selectedProducts.length
                                          .addCommaSeparator,
                                    )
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

                            // Total Qty
                            Flexible(
                              child: Text.rich(
                                TextSpan(
                                  text: 'Total Qty : ',
                                  children: [
                                    TextSpan(
                                      text: controller.selectedProducts
                                          .fold<num>(
                                              0, (p, eV) => p + (eV.quantity))
                                          .addCommaSeparator,
                                    )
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
                        const RSizedBox(height: 12),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                'Total Stock Value',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                            Text(
                              '${AcnooUtils.businessCurrency}${controller.selectedProducts.fold<num>(0, (p, eV) => p + (eV.purchasePrice * eV.quantity)).addCommaSeparator}',
                              style: Theme.of(context).textTheme.titleMedium,
                            )
                          ],
                        ),

                        const RSizedBox(height: 24),

                        //Add New Item Button
                        GestureDetector(
                          onTap: () async => await Get.to(
                            () => ItemSelector(
                              warehouseId:
                                  controller.selectedFromWarehouse.value,
                              addedList: controller.selectedProducts,
                            ),
                          )?.then((value) {
                            if (value == null ||
                                value is! TransactionableProduct) {
                              return;
                            }

                            controller.selectedProducts.add(value);
                            controller.update();
                          }),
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
                                const RSizedBox(width: 4),
                                Text(
                                  'Add New',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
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
