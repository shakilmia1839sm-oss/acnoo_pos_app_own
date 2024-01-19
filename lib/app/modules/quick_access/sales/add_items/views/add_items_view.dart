import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:searchfield/searchfield.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/helpers/number_formatter.dart';
import '../../../../../data/products/products/products_model.dart'
    as productsModel;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_dropdown_search_item.dart';
import '../controllers/add_items_controller.dart';
import '../widgets/add_items_drawer_settings.dart';
import '../widgets/serial_no_popup.dart';

class AddItemsView extends StatelessWidget {
  const AddItemsView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddItemsController>(
      init: AddItemsController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          key: controller.scaffoldKey,
          appBar: AppBar(
            title: Text(controller.isEditMode ? 'Edit Items' : 'Add Items'),
            actions: [
              IconButton(
                onPressed: () =>
                    controller.scaffoldKey.currentState?.openEndDrawer(),
                icon: Icon(
                  IconlyLight.setting,
                  size: 24,
                ),
              ),
            ],
          ),

          endDrawer: AddItemsSettingsDrawer(controller: controller),

          //Action Button
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
                const Gap(20),
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        controller.handleAddingProduct(
                          controller.selectedProduct.value,
                        );
                      }
                    },
                    style: AcnooButtonStyle.kPrimaryTextButton,
                    child: Text('Save'),
                  ),
                )
              ],
            ),
          ),

          body: AcnooScaffoldContainer(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: controller.formKey,
                child: Column(
                  children: [
                    //Item Name
                    Visibility(
                      visible: controller
                          .drawerSettings['Items Section']!['Item Name']!.value,
                      child: ObxValue(
                        (productList) => SearchField<productsModel.Product>(
                          controller: controller.itemNameController,
                          searchInputDecoration: InputDecoration(
                            labelText: 'Item Name*',
                            hintText: 'Enter Item Name',
                          ),
                          emptyWidget: AcnooDropdownSearchItem.emptyItem(
                            notFoundText: 'Item Not Found!',
                            onTrailingTap: () async {
                              FocusScope.of(context).unfocus();
                              await Get.toNamed('/product-list')?.then(
                                (value) => controller.update(),
                              );
                            },
                          ),
                          inputType: TextInputType.name,
                          itemHeight: kToolbarHeight,
                          offset: Offset(0, kToolbarHeight),
                          suggestions: [
                            // First Item
                            AcnooDropdownSearchItem.firstItem<
                                productsModel.Product>(
                              title: 'Showing saved products',
                              subTitle: 'Add New',
                              onTap: () async {
                                FocusScope.of(context).unfocus();
                                await Get.toNamed('/product-list')?.then(
                                  (value) => controller.update(),
                                );
                              },
                            ),

                            // Other Products
                            ...List.generate(
                              controller.productList.length,
                              (index) {
                                final sProduct = controller.productList[index];
                                return AcnooDropdownSearchItem.otherItems<
                                    productsModel.Product>(
                                  item: sProduct,
                                  searchKey: sProduct.name ?? '',
                                  leadingTitle: Text(
                                    sProduct.name ?? '',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  leadingSubtitle: Text(
                                    'Purchase: \$${sProduct.purchasePrice}',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 13,
                                      color: AcnooAppColors.k03,
                                    ),
                                  ),
                                  tralingTitle: Text(
                                    "Sale: \$${sProduct.salePrice}",
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 13,
                                      color: AcnooAppColors.k03,
                                    ),
                                  ),
                                  tralingSubtitle: Text.rich(
                                    TextSpan(
                                      text: 'Stock: ',
                                      children: [
                                        TextSpan(
                                          text: '${sProduct.quantity}',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 13,
                                            color: (sProduct.quantity ?? 0) <=
                                                    (sProduct.lowQuantity ?? 0)
                                                ? AcnooAppColors.k05
                                                : AcnooAppColors.k09,
                                          ),
                                        )
                                      ],
                                    ),
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: AcnooAppColors.k03,
                                    ),
                                  ),
                                );
                              },
                            )
                          ],
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please select a product first";
                            }
                            final selectedProduct =
                                controller.selectedProduct.value;

                            if (selectedProduct?.productName != value) {
                              return "Please select a valid product";
                            }

                            return null;
                          },
                          onSearchTextChanged: (query) {
                            controller.selectedProduct.value = null;
                            controller.clearIfProductisNull(
                              controller.selectedProduct.value,
                            );
                            controller.searchKey(query);

                            return List.generate(
                              controller.productList.length,
                              (index) {
                                final sProduct = controller.productList[index];
                                return AcnooDropdownSearchItem.otherItems<
                                    productsModel.Product>(
                                  searchKey: sProduct.name ?? '',
                                  leadingTitle: Text(
                                    sProduct.name ?? '',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  leadingSubtitle: Text(
                                    'Purchase: \$${sProduct.purchasePrice}',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 13,
                                      color: AcnooAppColors.k03,
                                    ),
                                  ),
                                  tralingTitle: Text(
                                    "Sale: \$${sProduct.salePrice}",
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 13,
                                      color: AcnooAppColors.k03,
                                    ),
                                  ),
                                  tralingSubtitle: Text.rich(
                                    TextSpan(
                                      text: 'Stock: ',
                                      children: [
                                        TextSpan(
                                          text: '${sProduct.quantity}',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 13,
                                            color: (sProduct.quantity ?? 0) <=
                                                    (sProduct.lowQuantity ?? 0)
                                                ? AcnooAppColors.k05
                                                : AcnooAppColors.k09,
                                          ),
                                        )
                                      ],
                                    ),
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: AcnooAppColors.k03,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          onSuggestionTap: (selected) {
                            FocusScope.of(context).unfocus();
                            controller.handleItemChanging(selected.item);
                            controller.getProductList();
                          },
                        ),
                        controller.productList,
                      ).marginOnly(bottom: 16),
                    ),

                    //Quantity & Free Qty
                    Visibility(
                      visible: controller
                              .drawerSettings['Items Section']!['Quantity']!
                              .value ||
                          controller
                              .drawerSettings['Items Section']![
                                  'Free Items Quantity']!
                              .value,
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              //Quanity
                              Visibility(
                                visible: controller
                                    .drawerSettings['Items Section']![
                                        'Quantity']!
                                    .value,
                                child: Expanded(
                                  child: TextFormField(
                                    controller: controller.quantityController,
                                    keyboardType: TextInputType.number,
                                    readOnly: controller.selectedProduct.value
                                            ?.serialNo?.isNotEmpty ??
                                        true,
                                    decoration: InputDecoration(
                                      labelText: 'Quantity*',
                                      hintText: 'Enter quantity',
                                      suffixIcon: IconButton(
                                        icon: Icon(FeatherIcons.list),
                                        onPressed: () => _getSerialPopup(
                                          context,
                                          controller: controller,
                                        ),
                                      ),
                                    ),
                                    inputFormatters: <TextInputFormatter>[
                                      FilteringTextInputFormatter.digitsOnly,
                                      AcnooInputNumberFormatter.commaSeparator,
                                    ],
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please enter quantity";
                                      }
                                      int quantity =
                                          int.parse(value.removeComma);

                                      if (quantity <= 0) {
                                        return "Quantity cannot be 0";
                                      }

                                      if (controller.selectedProduct.value !=
                                              null &&
                                          !controller.fromPurchase) {
                                        num productQuantity = controller
                                            .selectedProduct.value!.quantity;
                                        if (productQuantity < quantity) {
                                          return "Invalid quantity";
                                        }
                                      }

                                      return null;
                                    },
                                    onTap: () => (controller.selectedProduct
                                                .value?.serialNo?.isNotEmpty ??
                                            true)
                                        ? _getSerialPopup(
                                            context,
                                            controller: controller,
                                          )
                                        : AcnooUtils.clearIfZero(
                                            controller.quantityController,
                                          ),
                                  ),
                                ),
                              ),

                              //Free Quantity
                              Visibility(
                                visible: controller
                                        .drawerSettings['Items Section']![
                                            'Quantity']!
                                        .value &&
                                    controller
                                        .drawerSettings['Items Section']![
                                            'Free Items Quantity']!
                                        .value,
                                child: SizedBox(width: 16),
                              ),
                              Visibility(
                                visible: controller
                                    .drawerSettings['Items Section']![
                                        'Free Items Quantity']!
                                    .value,
                                child: Expanded(
                                  child: TextFormField(
                                    controller:
                                        controller.freeQuantityController,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      labelText: 'Free Items Qty',
                                      hintText: 'Ex. 0',
                                    ),
                                    inputFormatters: <TextInputFormatter>[
                                      FilteringTextInputFormatter.digitsOnly,
                                      AcnooInputNumberFormatter.commaSeparator,
                                    ],
                                    validator: (value) {
                                      if (value != null || value!.isNotEmpty) {
                                        if (!controller.fromPurchase) {
                                          int freeQty =
                                              int.tryParse(value) ?? 0;
                                          if (controller
                                                      .selectedProduct.value !=
                                                  null &&
                                              !controller.fromPurchase) {
                                            num productFreeQuantity = controller
                                                .selectedProduct
                                                .value!
                                                .freeQuantity;
                                            if (productFreeQuantity < freeQty) {
                                              return "Invalid quantity";
                                            }
                                          }
                                        }
                                      }
                                      return null;
                                    },
                                    onTap: () => AcnooUtils.clearIfZero(
                                      controller.freeQuantityController,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Gap(20),
                        ],
                      ),
                    ),

                    //Purchase Price & Sales Price
                    Visibility(
                      visible: controller
                              .drawerSettings['Items Price']!['Purchase Price']!
                              .value ||
                          controller
                              .drawerSettings['Items Price']!['Sales Price']!
                              .value,
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Visibility(
                                visible: controller
                                    .drawerSettings['Items Price']![
                                        'Purchase Price']!
                                    .value,
                                child: Expanded(
                                  child: TextFormField(
                                    controller:
                                        controller.purchasePriceController,
                                    keyboardType: TextInputType.number,
                                    // readOnly: true,
                                    decoration: InputDecoration(
                                      labelText: 'Purchase Price*',
                                      hintText: 'Ex. 10',
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please enter purchase price";
                                      }
                                      return null;
                                    },

                                    inputFormatters: [
                                      AcnooInputNumberFormatter.commaSeparator,
                                    ],
                                    onTap: () => AcnooUtils.clearIfZero(
                                      controller.purchasePriceController,
                                    ),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible: controller
                                        .drawerSettings['Items Price']![
                                            'Purchase Price']!
                                        .value &&
                                    controller
                                        .drawerSettings['Items Price']![
                                            'Sales Price']!
                                        .value,
                                child: SizedBox(width: 16),
                              ),
                              Visibility(
                                visible: controller
                                    .drawerSettings['Items Price']![
                                        'Sales Price']!
                                    .value,
                                child: Expanded(
                                  child: TextFormField(
                                    controller: controller.salesPriceController,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      labelText: 'Sales Price*',
                                      hintText: 'Ex. 10',
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please enter sales price";
                                      }
                                      return null;
                                    },
                                    inputFormatters: [
                                      AcnooInputNumberFormatter.commaSeparator,
                                    ],
                                    onTap: () => AcnooUtils.clearIfZero(
                                      controller.salesPriceController,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Gap(20),
                        ],
                      ),
                    ),

                    //Dealer Price & Wholesale Price
                    Visibility(
                      visible: controller
                              .drawerSettings['Items Price']!['Dealer Price']!
                              .value ||
                          controller
                              .drawerSettings['Items Price']![
                                  'Wholesale Price']!
                              .value,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Visibility(
                                visible: controller
                                    .drawerSettings['Items Price']![
                                        'Dealer Price']!
                                    .value,
                                child: Expanded(
                                  child: TextFormField(
                                    controller:
                                        controller.dealerPriceController,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      labelText: 'Dealer Price',
                                      hintText: 'Ex. 1000',
                                    ),
                                    inputFormatters: [
                                      AcnooInputNumberFormatter.commaSeparator,
                                    ],
                                    onTap: () => AcnooUtils.clearIfZero(
                                      controller.dealerPriceController,
                                    ),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible: controller
                                        .drawerSettings['Items Price']![
                                            'Dealer Price']!
                                        .value &&
                                    controller
                                        .drawerSettings['Items Price']![
                                            'Wholesale Price']!
                                        .value,
                                child: SizedBox(width: 16),
                              ),
                              Visibility(
                                visible: controller
                                    .drawerSettings['Items Price']![
                                        'Wholesale Price']!
                                    .value,
                                child: Expanded(
                                  child: TextFormField(
                                    controller:
                                        controller.wholesalePriceController,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      labelText: 'Wholesale Price',
                                      hintText: 'Ex. 1000',
                                    ),
                                    inputFormatters: [
                                      AcnooInputNumberFormatter.commaSeparator,
                                    ],
                                    onTap: () => AcnooUtils.clearIfZero(
                                      controller.wholesalePriceController,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Gap(20),
                        ],
                      ),
                    ),

                    //Without Tax
                    Visibility(
                      visible: controller
                          .drawerSettings['Items Price']!['Tax Rate']!.value,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: DropdownButtonFormField2(
                                  hint: Text('Select one'),
                                  decoration: InputDecoration(
                                    label: Text(
                                      'Without Tax',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 18,
                                        color: AcnooAppColors.k02,
                                      ),
                                    ),
                                  ),
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontSize: 16,
                                    color: AcnooAppColors.k02,
                                  ),
                                  iconStyleData: IconStyleData(
                                      icon: Icon(UniconsLine.angle_down)),
                                  dropdownStyleData: DropdownStyleData(
                                    width: 175,
                                    maxHeight: 300,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6)),
                                  ),
                                  items: [
                                    DropdownMenuItem(
                                      child: Text('With Tax'),
                                      value: 'With Tax',
                                    ),
                                    DropdownMenuItem(
                                      child: Text('Without Tax'),
                                      value: 'Without Tax',
                                    )
                                  ],
                                  onChanged: (value) {},
                                ),
                              ),
                              Expanded(child: SizedBox())
                            ],
                          ),
                          const Gap(20),
                        ],
                      ),
                    ),

                    //Discount Sales Price
                    Visibility(
                      visible: controller
                          .drawerSettings['Items Price']![
                              'Discount sales price']!
                          .value,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: controller.discountSalesPriceController,
                            decoration: InputDecoration(
                              labelText: 'Discount Sales Price',
                              hintText: 'Ex 30',
                              suffixIcon: Container(
                                margin: const EdgeInsets.all(8),
                                width: 136,
                                child: DropdownButton2(
                                  underline: SizedBox(),
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                      color: AcnooAppColors.kParagraphColor),
                                  customButton: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(
                                        color: AcnooAppColors.k03
                                            .withOpacity(0.10)),
                                    alignment: Alignment.center,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          controller.selectedDiscountType ??
                                              'Percentage',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color:
                                                AcnooAppColors.kParagraphColor,
                                          ),
                                        ),
                                        Icon(UniconsLine.angle_down)
                                      ],
                                    ),
                                  ),
                                  items: [
                                    DropdownMenuItem(
                                      child: Text('Percentage'),
                                      value: 'Percentage',
                                    ),
                                    DropdownMenuItem(
                                      child: Text('Fixed'),
                                      value: 'Fixed',
                                    ),
                                  ],
                                  value: controller.selectedDiscountType ??
                                      'Percentage',
                                  onChanged: (value) {
                                    controller.selectedDiscountType = value;
                                    controller.update();
                                  },
                                ),
                              ),
                            ),
                            onTap: () => AcnooUtils.clearIfZero(
                              controller.discountSalesPriceController,
                            ),
                            inputFormatters: [
                              AcnooInputNumberFormatter.commaSeparator,
                            ],
                          ),
                          const Gap(20),
                        ],
                      ),
                    ),

                    //Description
                    Visibility(
                      visible: controller
                          .drawerSettings['Items Section']!['Description']!
                          .value,
                      child: TextField(
                        maxLines: 3,
                        decoration: InputDecoration(
                          labelText: 'Description',
                          hintText: 'Enter description',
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

  Future<void> _getSerialPopup(
    BuildContext context, {
    required AddItemsController controller,
  }) async {
    if (controller.selectedProduct.value == null) {
      showScaffoldToast(
        context: context,
        message: "Please select a product first",
      );
    } else {
      var _slResult = await showDialog(
        context: context,
        builder: (popupContext) => controller.fromPurchase
            ? PurchaseProductSerialNoPopup(
                productName: controller.itemNameController.text,
                previousSerialNumbers:
                    controller.selectedProduct.value?.serialNo ?? [],
                newlyAddedSerials:
                    controller.selectedProduct.value?.selectedSerialNo ?? [],
                onSave: (updatedSL) {
                  controller.selectedProduct.value?.selectedSerialNo =
                      updatedSL;
                },
              )
            : SaleProductSerialNoPopup(
                productName: controller.itemNameController.text,
                availableSerials: controller.availableSerial,
                selectedSerials: controller.selectedSerial,
                isEditMode: controller.isEditMode,
                onSave: (updatedSL) {
                  controller.selectedSerial(updatedSL);
                  controller.update();
                },
              ),
      );

      if (_slResult != null && _slResult is int) {
        controller.quantityController.text = _slResult.toString();
      }
    }
  }
}
