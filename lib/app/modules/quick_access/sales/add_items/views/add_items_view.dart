import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:electronics_pos/app/widgets/helper_widgets/acnoo_dropdown_search_item.dart';
import 'package:feather_icons/feather_icons.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:searchfield/searchfield.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../core/helpers/number_formatter.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/theme/add_serial_no.dart';
import '../controllers/add_items_controller.dart';
import '../../../../../data/products/products/products_model.dart';
import '../widgets/search_item_widget.dart';
import '../../../../../widgets/common_widgets.dart';
import '../widgets/add_items_drawer_settings.dart';

class AddItemsView extends StatelessWidget {
  const AddItemsView({Key? key}) : super(key: key);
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
                  size: 24.spMax,
                ),
              ),
            ],
          ),

          endDrawer: AddItemsSettingsDrawer(controller: controller),

          //Action Button
          bottomNavigationBar: Container(
            padding: REdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
                RSizedBox.horizontal(20),
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      if (controller.formKey.currentState!.validate()) {
                        controller.handleAddingProduct(
                            controller.selectedProduct.value);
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
            child: controller.isLoading.value
                ? Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: REdgeInsets.all(20),
                    child: Obx(
                      () => Form(
                        key: controller.formKey,
                        // autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          children: [
                            //Item Name
                            Visibility(
                              visible: controller
                                  .drawerSettings['Items Section']![
                                      'Item Name']!
                                  .value,
                              child: Column(
                                children: [
                                  SearchField<Product>(
                                    controller: controller.itemNameController,
                                    searchInputDecoration: InputDecoration(
                                      labelText: 'Item Name*',
                                      hintText: 'Enter Item Name',
                                    ),
                                    onSearchTextChanged: (p0) {
                                      if (p0.isEmpty) {
                                        controller.handleItemChanging(null);

                                        controller.selectedProduct(null);

                                        controller.serialNumbers.clear();
                                        controller.update();
                                      }
                                      final List<SearchFieldListItem<Product>>
                                          suggestionList =
                                          controller.productsRepo.productList
                                              .where(
                                                (product) => product.name!
                                                    .toLowerCase()
                                                    .contains(
                                                      p0.toLowerCase(),
                                                    ),
                                              )
                                              .map(
                                                (product) =>
                                                    SearchFieldListItem(
                                                  product.name!,
                                                  item: product,
                                                  child: SearchDropdownItem(
                                                    product: product,
                                                  ),
                                                ),
                                              )
                                              .toList();

                                      return suggestionList;
                                    },
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "Please select a product first";
                                      }
                                      return null;
                                    },
                                    maxSuggestionsInViewPort: 4,
                                    scrollbarAlwaysVisible: false,
                                    offset: Offset(0, kToolbarHeight),
                                    itemHeight: (57 + 10).h,
                                    emptyWidget: Padding(
                                      padding: REdgeInsets.symmetric(
                                          horizontal: 16, vertical: 16),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Item not found',
                                            style: AcnooTextStyle.kSubtitleText
                                                .copyWith(
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.w500,
                                              color: AcnooAppColors.k02,
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () async {
                                              FocusScope.of(context).unfocus();
                                              await Get.toNamed('/product-list')
                                                  ?.then(
                                                (value) => controller.update(),
                                              );
                                            },
                                            child: Row(
                                              children: [
                                                Icon(
                                                  Icons.add_circle,
                                                  color:
                                                      AcnooAppColors.kPrimary,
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
                                                'Showing saved products',
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 15.sp,
                                                  fontWeight: FontWeight.w500,
                                                  color: AcnooAppColors.k02,
                                                ),
                                              ),
                                              InkWell(
                                                onTap: () async {
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                  await Get.toNamed(
                                                          '/product-list')
                                                      ?.then(
                                                    (value) =>
                                                        controller.update(),
                                                  );
                                                },
                                                child: Row(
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
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),

                                      //All Products
                                      ...controller.productsRepo.productList
                                          .map(
                                            (product) => AcnooDropdownSearchItem
                                                .otherItems<Product>(
                                              searchKey: product.name ?? '',
                                              leadingTitle:
                                                  Text(product.name ?? ''),
                                              leadingSubtitle: Text(
                                                'Purchase: \$${product.purchasePrice}',
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 13,
                                                  color: AcnooAppColors.k03,
                                                ),
                                              ),
                                              tralingTitle: Text(
                                                "Sale: \$${product.salePrice}",
                                                style: AcnooTextStyle
                                                    .kSubtitleText
                                                    .copyWith(
                                                  fontSize: 13,
                                                  color: AcnooAppColors.k03,
                                                ),
                                              ),
                                              tralingSubtitle: Text.rich(
                                                TextSpan(
                                                  text: ' Stock: ',
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
                                                      .copyWith(
                                                    fontSize: 13.sp,
                                                    color: AcnooAppColors.k03,
                                                  ),
                                                  children: [
                                                    TextSpan(
                                                      text:
                                                          "${product.quantity}",
                                                      style: AcnooTextStyle
                                                          .kSubtitleText
                                                          .copyWith(
                                                        fontSize: 13.sp,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color:
                                                            AcnooAppColors.k09,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              item: product,
                                            ),
                                          )
                                          .toList()
                                    ],
                                    onSuggestionTap: (selected) {
                                      FocusScope.of(context).unfocus();
                                      controller
                                          .handleItemChanging(selected.item);
                                    },
                                  ),
                                  RSizedBox(height: 20),
                                ],
                              ),
                            ),

                            //Quantity & Free Qty
                            Visibility(
                              visible: controller
                                      .drawerSettings['Items Section']![
                                          'Quantity']!
                                      .value ||
                                  controller
                                      .drawerSettings['Items Section']![
                                          'Free Items Quantity']!
                                      .value,
                              child: Column(
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      //Quanity
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Section']![
                                                'Quantity']!
                                            .value,
                                        child: Expanded(
                                          child: TextFormField(
                                            controller:
                                                controller.quantityController,
                                            keyboardType: TextInputType.number,
                                            decoration: InputDecoration(
                                              labelText: 'Quantity*',
                                              hintText: 'Enter quantity',
                                              suffixIcon: IconButton(
                                                onPressed: () {
                                                  if (controller.selectedProduct
                                                          .value ==
                                                      null) {
                                                    showScaffoldToast(
                                                      context: context,
                                                      message:
                                                          "Please select a product first",
                                                    );
                                                  } else {
                                                    Get.dialog(
                                                      QtySerialPopup(
                                                        productName: controller
                                                            .itemNameController
                                                            .text,
                                                        previousSLNo: (controller
                                                                    .isEditMode &&
                                                                !controller
                                                                    .fromPurchase)
                                                            ? (controller
                                                                    .editItem
                                                                    ?.serialNo ??
                                                                [])
                                                            : (controller
                                                                    .selectedProduct
                                                                    .value
                                                                    ?.serialNo ??
                                                                []),
                                                        serialNumbers:
                                                            controller
                                                                .serialNumbers,
                                                        saleSerialNumbers: controller
                                                                .fromPurchase
                                                            ? null
                                                            : controller
                                                                .saleSerialNumbers,
                                                        maxLimit: (int.parse(
                                                              controller
                                                                      .quantityController
                                                                      .text
                                                                      .isEmpty
                                                                  ? '0'
                                                                  : controller
                                                                      .quantityController
                                                                      .text,
                                                            ) +
                                                            int.parse(
                                                              controller
                                                                      .freeQuantityController
                                                                      .text
                                                                      .isEmpty
                                                                  ? '0'
                                                                  : controller
                                                                      .freeQuantityController
                                                                      .text,
                                                            )),
                                                        fromSales: !controller
                                                            .fromPurchase,
                                                        isEditMode: controller
                                                            .isEditMode,
                                                      ),
                                                    );
                                                  }
                                                },
                                                icon: Icon(FeatherIcons.list),
                                              ),
                                            ),
                                            inputFormatters: <TextInputFormatter>[
                                              FilteringTextInputFormatter
                                                  .digitsOnly,
                                              AcnooInputNumberFormatter
                                                  .commaSeparator,
                                            ],
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return "Please enter quantity";
                                              }
                                              int quantity =
                                                  int.parse(value.removeComma);

                                              if (quantity <= 0) {
                                                return "Quantity cannot be 0";
                                              }

                                              if (controller.selectedProduct
                                                          .value !=
                                                      null &&
                                                  !controller.fromPurchase) {
                                                num productQuantity = controller
                                                        .selectedProduct
                                                        .value!
                                                        .quantity ??
                                                    0;
                                                if (productQuantity <
                                                    quantity) {
                                                  return "Invalid quantity";
                                                }
                                              }

                                              return null;
                                            },
                                            onTap: () => AcnooUtils.clearIfZero(
                                                controller.quantityController),
                                          ),
                                        ),
                                      ),

                                      //Free Quantity
                                      Visibility(
                                          visible: controller
                                                  .drawerSettings[
                                                      'Items Section']![
                                                      'Quantity']!
                                                  .value &&
                                              controller
                                                  .drawerSettings[
                                                      'Items Section']![
                                                      'Free Items Quantity']!
                                                  .value,
                                          child: RSizedBox(width: 16)),
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Section']![
                                                'Free Items Quantity']!
                                            .value,
                                        child: Expanded(
                                          child: TextFormField(
                                            controller: controller
                                                .freeQuantityController,
                                            keyboardType: TextInputType.number,
                                            decoration: InputDecoration(
                                              labelText: 'Free Items Qty',
                                              hintText: 'Ex. 0',
                                            ),
                                            inputFormatters: <TextInputFormatter>[
                                              FilteringTextInputFormatter
                                                  .digitsOnly,
                                              AcnooInputNumberFormatter
                                                  .commaSeparator,
                                            ],
                                            validator: (value) {
                                              if (value != null ||
                                                  value!.isNotEmpty) {
                                                if (!controller.fromPurchase) {
                                                  int freeQty =
                                                      int.tryParse(value) ?? 0;
                                                  if (controller.selectedProduct
                                                              .value !=
                                                          null &&
                                                      !controller
                                                          .fromPurchase) {
                                                    num productFreeQuantity =
                                                        controller
                                                                .selectedProduct
                                                                .value!
                                                                .freeQuantity ??
                                                            0;
                                                    if (productFreeQuantity <
                                                        freeQty) {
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
                                  RSizedBox(height: 20),
                                ],
                              ),
                            ),

                            //Purchase Price & Sales Price
                            Visibility(
                              visible: controller
                                      .drawerSettings['Items Price']![
                                          'Purchase Price']!
                                      .value ||
                                  controller
                                      .drawerSettings['Items Price']![
                                          'Sales Price']!
                                      .value,
                              child: Column(
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Price']![
                                                'Purchase Price']!
                                            .value,
                                        child: Expanded(
                                          child: TextFormField(
                                            controller: controller
                                                .purchasePriceController,
                                            keyboardType: TextInputType.number,
                                            // readOnly: true,
                                            decoration: InputDecoration(
                                              labelText: 'Purchase Price*',
                                              hintText: 'Ex. 10',
                                            ),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return "Please enter purchase price";
                                              }
                                              return null;
                                            },

                                            inputFormatters: [
                                              AcnooInputNumberFormatter
                                                  .commaSeparator,
                                            ],
                                            onTap: () => AcnooUtils.clearIfZero(
                                              controller
                                                  .purchasePriceController,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                          visible: controller
                                                  .drawerSettings[
                                                      'Items Price']![
                                                      'Purchase Price']!
                                                  .value &&
                                              controller
                                                  .drawerSettings[
                                                      'Items Price']![
                                                      'Sales Price']!
                                                  .value,
                                          child: RSizedBox(width: 16)),
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Price']![
                                                'Sales Price']!
                                            .value,
                                        child: Expanded(
                                          child: TextFormField(
                                            controller:
                                                controller.salesPriceController,
                                            keyboardType: TextInputType.number,
                                            decoration: InputDecoration(
                                              labelText: 'Sales Price*',
                                              hintText: 'Ex. 10',
                                            ),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return "Please enter sales price";
                                              }
                                              return null;
                                            },
                                            inputFormatters: [
                                              AcnooInputNumberFormatter
                                                  .commaSeparator,
                                            ],
                                            onTap: () => AcnooUtils.clearIfZero(
                                              controller.salesPriceController,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  RSizedBox(height: 20),
                                ],
                              ),
                            ),

                            //Dealer Price & Wholesale Price
                            Visibility(
                              visible: controller
                                      .drawerSettings['Items Price']![
                                          'Dealer Price']!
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
                                            controller: controller
                                                .dealerPriceController,
                                            keyboardType: TextInputType.number,
                                            decoration: InputDecoration(
                                              labelText: 'Dealer Price',
                                              hintText: 'Ex. 1000',
                                            ),
                                            inputFormatters: [
                                              AcnooInputNumberFormatter
                                                  .commaSeparator,
                                            ],
                                            onTap: () => AcnooUtils.clearIfZero(
                                              controller.dealerPriceController,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                          visible: controller
                                                  .drawerSettings[
                                                      'Items Price']![
                                                      'Dealer Price']!
                                                  .value &&
                                              controller
                                                  .drawerSettings[
                                                      'Items Price']![
                                                      'Wholesale Price']!
                                                  .value,
                                          child: RSizedBox(width: 16)),
                                      Visibility(
                                        visible: controller
                                            .drawerSettings['Items Price']![
                                                'Wholesale Price']!
                                            .value,
                                        child: Expanded(
                                          child: TextFormField(
                                            controller: controller
                                                .wholesalePriceController,
                                            keyboardType: TextInputType.number,
                                            decoration: InputDecoration(
                                              labelText: 'Wholesale Price',
                                              hintText: 'Ex. 1000',
                                            ),
                                            inputFormatters: [
                                              AcnooInputNumberFormatter
                                                  .commaSeparator,
                                            ],
                                            onTap: () => AcnooUtils.clearIfZero(
                                              controller
                                                  .wholesalePriceController,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  RSizedBox(height: 20),
                                ],
                              ),
                            ),

                            //Without Tax
                            Visibility(
                              visible: controller
                                  .drawerSettings['Items Price']!['Tax Rate']!
                                  .value,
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
                                              style: AcnooTextStyle
                                                  .kSubtitleText
                                                  .copyWith(
                                                fontSize: 18.spMax,
                                                color: AcnooAppColors.k02,
                                              ),
                                            ),
                                          ),
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontSize: 16.sp,
                                            color: AcnooAppColors.k02,
                                          ),
                                          iconStyleData: IconStyleData(
                                              icon:
                                                  Icon(UniconsLine.angle_down)),
                                          dropdownStyleData: DropdownStyleData(
                                            width: 175.w,
                                            maxHeight: 300.h,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(6)),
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
                                  RSizedBox(height: 20),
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
                                    controller:
                                        controller.discountSalesPriceController,
                                    decoration: InputDecoration(
                                      labelText: 'Discount Sales Price',
                                      hintText: 'Ex 30',
                                      suffixIcon: Container(
                                        margin: REdgeInsets.all(8),
                                        width: 136.w,
                                        child: DropdownButton2(
                                          underline: SizedBox(),
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                                  color: AcnooAppColors
                                                      .kParagraphColor),
                                          customButton: Container(
                                            padding: REdgeInsets.symmetric(
                                                horizontal: 16, vertical: 8),
                                            decoration: BoxDecoration(
                                                color: AcnooAppColors.k03
                                                    .withOpacity(0.10)),
                                            alignment: Alignment.center,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  controller
                                                          .selectedDiscountType ??
                                                      'Percentage',
                                                  style: AcnooTextStyle
                                                      .kSubtitleText
                                                      .copyWith(
                                                    fontSize: 12.spMax,
                                                    fontWeight: FontWeight.w500,
                                                    color: AcnooAppColors
                                                        .kParagraphColor,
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
                                          value:
                                              controller.selectedDiscountType ??
                                                  'Percentage',
                                          onChanged: (value) {
                                            controller.selectedDiscountType =
                                                value;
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
                                  RSizedBox(height: 20),
                                ],
                              ),
                            ),

                            //Description
                            Visibility(
                              visible: controller
                                  .drawerSettings['Items Section']![
                                      'Description']!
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
      ),
    );
  }
}
