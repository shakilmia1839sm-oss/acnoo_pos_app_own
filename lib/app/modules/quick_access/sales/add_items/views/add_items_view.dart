import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:searchfield/searchfield.dart';
import 'package:unicons/unicons.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/helpers/number_formatter.dart';
import '../../../../../data/products/products/product_search_list_model.dart'
    as pslm;
import '../../../../../../services/language/lang_keys.dart';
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
    final _screenXPadding = AcnooGlobalSpacing.screeXPadding;
    final _screenYPadding = AcnooGlobalSpacing.screeYPadding;
    return GetBuilder<AddItemsController>(
      init: AddItemsController(),
      builder: (controller) => GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          key: controller.scaffoldKey,
          appBar: AppBar(
            title: Text(controller.isEditMode
                ? LangKeys.editItems.tr
                : LangKeys.addItems.tr),
            actions: [
              IconButton(
                onPressed: () =>
                    controller.scaffoldKey.currentState?.openEndDrawer(),
                icon: Icon(IconlyLight.setting, size: 24),
              ),
            ],
          ),

          endDrawer: AddItemsSettingsDrawer(controller: controller),
          onEndDrawerChanged: (isOpened) {
            controller.handleSavingSettings(
              isOpened: isOpened,
              onError: (error) => showScaffoldToast(
                context: context,
                message: error,
              ),
            );
          },

          //Action Button
          bottomNavigationBar: Container(
            padding: REdgeInsets.symmetric(
              horizontal: _screenXPadding,
              vertical: _screenYPadding,
            ),
            color: AcnooAppColors.kWhite,
            child: Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      if (controller.isEditMode) {
                        controller.removeProduct(
                          controller.selectedProduct.value,
                        );
                      }

                      Get.back(closeOverlays: true);
                    },
                    style: AcnooButtonStyle.kTertiaryButton,
                    child: Text(controller.isEditMode
                        ? LangKeys.delete.tr
                        : LangKeys.cancel.tr),
                  ),
                ),
                const RSizedBox(width: 20),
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
                    child: Text(LangKeys.save.tr),
                  ),
                )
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
                    // Warehouse
                    Visibility(
                      visible: controller.fromPurchase,
                      child: DropdownButtonFormField2<int?>(
                        style: AcnooDropdownStyle.textStyle,
                        iconStyleData: AcnooDropdownStyle.iconStyle,
                        buttonStyleData: AcnooDropdownStyle.buttonStyle,
                        dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
                        menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
                        decoration: InputDecoration(
                          labelText: LangKeys.wareHouse.tr,
                        ),
                        value: controller.selectedWarehouse,
                        items: controller.warehouseRepo.warehouseList
                            .map(
                              (warehouse) => DropdownMenuItem<int?>(
                                child: Text(warehouse.name ?? 'N/A'),
                                value: warehouse.id,
                              ),
                            )
                            .toList()
                          ..insert(
                            0,
                            DropdownMenuItem(
                              child: Text(LangKeys.inHouse.tr),
                              value: null,
                            ),
                          ),
                        onChanged: (value) {
                          controller.selectedWarehouse = value;
                          controller.update();
                        },
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        /*  validator: !controller.fromPurchase &&
                                controller.warehouseRepo.warehouseList.isEmpty
                            ? null
                            : (value) {
                                if (value == null) {
                                  return 'Please select warehouse';
                                }
                                return null;
                              }, */
                      ).marginOnly(bottom: 16),
                    ),

                    //Item Name
                    ObxValue(
                      (productList) => SearchField<pslm.Product?>(
                        controller: controller.itemNameController,
                        searchInputDecoration: InputDecoration(
                          labelText: '${LangKeys.itemName.tr}*',
                          hintText: LangKeys.enterItemName.tr,
                        ),
                        emptyWidget: AcnooDropdownSearchItem.emptyItem(
                          notFoundText: '${LangKeys.itemNotFound.tr}!',
                          /*
                          onTrailingTap: () async {
                            FocusScope.of(context).unfocus();
                            await Get.toNamed('/product-list')?.then(
                              (value) => controller.update(),
                            );
                          },
                          */
                        ),
                        inputType: TextInputType.name,
                        itemHeight: 100,
                        offset: Offset(0, kToolbarHeight - 8),
                        suggestions: [
                          // First Item
                          /*
                          AcnooDropdownSearchItem.firstItem<pslm.Product?>(
                            title: 'Showing saved products',
                            subTitle: 'Add New',
                            onTap: () async {
                              FocusScope.of(context).unfocus();
                              await Get.toNamed('/product-list')?.then(
                                (value) => controller.update(),
                              );
                            },
                          ),
                          */

                          // Other Products
                          ...List.generate(
                            productList.length,
                            (index) {
                              final _sProduct = productList[index];
                              return AcnooDropdownSearchItem.productItems<
                                  pslm.Product?>(
                                item: _sProduct,
                                searchKey: _sProduct?.name ?? '',
                                productName: Text(
                                  _sProduct?.name ?? 'N/A',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                                stockQuantity: Text.rich(
                                  TextSpan(
                                    text: '${LangKeys.stock.tr}: ',
                                    children: [
                                      TextSpan(
                                        text: '${_sProduct?.quantity}',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontSize: 13,
                                          color: (_sProduct?.quantity ?? 0) <=
                                                  (_sProduct?.lowQuantity ?? 0)
                                              ? AcnooAppColors.k05
                                              : AcnooAppColors.k09,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                purchasePrice: (_sProduct?.purchasePrice ?? 0)
                                    .addCommaSeparator,
                                salePrice: (_sProduct?.salePrice ?? 0)
                                    .addCommaSeparator,
                                color: _sProduct?.color,
                                size: _sProduct?.size,
                                weight: _sProduct?.weight,
                                capacity:
                                    _sProduct?.capacity ?? LangKeys.notFound.tr,
                                productType: _sProduct?.type,
                              );
                            },
                          )
                        ],
                        maxSuggestionsInViewPort: 4,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return LangKeys.pleaseSelectAProductFirst.tr;
                          }
                          final selectedProduct =
                              controller.selectedProduct.value;

                          if (selectedProduct?.productName != value) {
                            return LangKeys.pleaseSelectAValidProduct.tr;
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
                            productList.length,
                            (index) {
                              final _sProduct = productList[index];
                              return AcnooDropdownSearchItem.productItems<
                                  pslm.Product?>(
                                item: _sProduct,
                                searchKey: _sProduct?.name ?? '',
                                productName: Text(
                                  _sProduct?.name ?? 'N/A',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                                stockQuantity: Text.rich(
                                  TextSpan(
                                    text: '${LangKeys.stock.tr}: ',
                                    children: [
                                      TextSpan(
                                        text: '${_sProduct?.quantity}',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(
                                          fontSize: 13,
                                          color: (_sProduct?.quantity ?? 0) <=
                                                  (_sProduct?.lowQuantity ?? 0)
                                              ? AcnooAppColors.k05
                                              : AcnooAppColors.k09,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                purchasePrice: (_sProduct?.purchasePrice ?? 0)
                                    .addCommaSeparator,
                                salePrice: (_sProduct?.salePrice ?? 0)
                                    .addCommaSeparator,
                                color: _sProduct?.color,
                                size: _sProduct?.size,
                                weight: _sProduct?.weight,
                                capacity: _sProduct?.capacity,
                                productType: _sProduct?.type,
                              );
                            },
                          );
                        },
                        onSuggestionTap: (selected) {
                          FocusScope.of(context).unfocus();
                          controller.handleItemChanging(selected.item);
                        },
                      ),
                      controller.productList,
                    ).marginOnly(bottom: 20),

                    //Quantity & Free Qty
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //Quanity
                        Expanded(
                          child: TextFormField(
                            controller: controller.quantityController,
                            keyboardType: TextInputType.number,
                            readOnly: controller.selectedProduct.value?.serialNo
                                    ?.isNotEmpty ??
                                true,
                            decoration: InputDecoration(
                              labelText: '${LangKeys.quantity}*',
                              hintText: 'EX: 5',
                              suffixIcon: Visibility(
                                visible: controller.selectedProduct.value
                                        ?.serialNo?.isNotEmpty ??
                                    false,
                                child: IconButton(
                                  onPressed: () =>
                                      _getSerialPopup(context, controller),
                                  icon: Icon(FeatherIcons.list),
                                ),
                              ),
                            ),
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.digitsOnly,
                              AcnooInputNumberFormatter.commaSeparator,
                            ],
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return LangKeys.quantityCannotBeEmpty.tr;
                              }
                              final _enteredQty =
                                  num.tryParse(value.removeComma) ?? 0;

                              if (_enteredQty <= 0) {
                                return LangKeys.quantityCannotBeZero.tr;
                              }
                              final _product = controller.selectedProduct.value;

                              if (_product == null) return null;
                              if (controller.fromPurchase) return null;

                              final _enteredFreeQty = num.tryParse(controller
                                      .freeQuantityController
                                      .text
                                      .removeComma) ??
                                  0;

                              final _availableQuantity =
                                  ((_product.productQuantity ?? 0) +
                                          (_product.productFreeQuantity ?? 0)) -
                                      _enteredFreeQty;
                              if (_enteredQty > _availableQuantity) {
                                return 'Insufficient quantity';
                              }

                              return null;
                            },
                            onTap: () {
                              AcnooUtils.clearIfZero(
                                controller.quantityController,
                              );
                              if (controller.selectedProduct.value?.serialNo
                                      ?.isNotEmpty ??
                                  true) {
                                _getSerialPopup(context, controller);
                              }
                            },
                          ),
                        ),
                        Visibility(
                          visible: controller.drawerSettings["item_stock"]
                                  ?["free_quantity"] ??
                              false,
                          child: RSizedBox(width: 16),
                        ),

                        //Free Quantity
                        Visibility(
                          visible: controller.drawerSettings["item_stock"]
                                  ?["free_quantity"] ??
                              false,
                          child: Expanded(
                            child: TextFormField(
                              controller: controller.freeQuantityController,
                              keyboardType: TextInputType.number,
                              readOnly: controller.selectedProduct.value
                                      ?.serialNo?.isNotEmpty ??
                                  true,
                              decoration: InputDecoration(
                                labelText: LangKeys.freeQuantity.tr,
                                hintText: 'EX: 2',
                                suffixIcon: Visibility(
                                  visible: controller.selectedProduct.value
                                          ?.serialNo?.isNotEmpty ??
                                      false,
                                  child: IconButton(
                                    onPressed: () => _getSerialPopup(
                                      context,
                                      controller,
                                      isFree: true,
                                    ),
                                    icon: Icon(FeatherIcons.list),
                                  ),
                                ),
                              ),
                              inputFormatters: <TextInputFormatter>[
                                FilteringTextInputFormatter.digitsOnly,
                                AcnooInputNumberFormatter.commaSeparator,
                              ],
                              validator: (value) {
                                if (value == null || value.isEmpty) return null;
                                final _fq =
                                    num.tryParse(value.removeComma) ?? 0;
                                if (controller.fromPurchase && (_fq < 0)) {
                                  return LangKeys.invalidFreeQuantity.tr;
                                }

                                if (!controller.fromPurchase) {
                                  final _p = controller.selectedProduct.value;
                                  if (_p != null &&
                                      (_p.productFreeQuantity ?? 0) < _fq) {
                                    return LangKeys.insufficientFreeQuantity.tr;
                                  }
                                }
                                return null;
                              },
                              onTap: () {
                                AcnooUtils.clearIfZero(
                                  controller.freeQuantityController,
                                );
                                if (controller.selectedProduct.value?.serialNo
                                        ?.isNotEmpty ??
                                    true) {
                                  _getSerialPopup(
                                    context,
                                    controller,
                                    isFree: true,
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ).marginOnly(bottom: 20.h),

                    //Purchase Price & Sales Price
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: controller.purchasePriceController,
                            keyboardType: TextInputType.number,
                            enabled: !(!controller.fromPurchase &&
                                controller.selectedPartyType != null &&
                                controller.selectedPartyType != "1"),
                            decoration: InputDecoration(
                              labelText: '${LangKeys.purchasePrice.tr}',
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
                            onChanged: (value) =>
                                controller.calculatePartyDiscount(),
                          ),
                        ),
                        const RSizedBox(width: 16),
                        Expanded(
                          child: TextFormField(
                            controller: controller.salesPriceController,
                            enabled: !(!controller.fromPurchase &&
                                controller.selectedPartyType != null &&
                                controller.selectedPartyType != "3"),
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: LangKeys.salePrices.tr,
                              hintText: 'Ex. 10',
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return LangKeys.pleaseEnterSalePrice.tr;
                              }
                              return null;
                            },
                            onChanged: (value) =>
                                controller.calculatePartyDiscount(),
                            inputFormatters: [
                              AcnooInputNumberFormatter.commaSeparator,
                            ],
                            onTap: () => AcnooUtils.clearIfZero(
                              controller.salesPriceController,
                            ),
                          ),
                        ),
                      ],
                    ).marginOnly(bottom: 20),

                    //Dealer Price & Wholesale Price
                    Visibility(
                      visible: controller
                              .drawerSettings["price"]!["dealer_price"]! ||
                          controller
                              .drawerSettings["price"]!["wholesale_price"]!,
                      child: Row(
                        children: [
                          Visibility(
                            visible: controller
                                .drawerSettings["price"]!["dealer_price"]!,
                            child: Expanded(
                              child: TextFormField(
                                controller: controller.dealerPriceController,
                                keyboardType: TextInputType.number,
                                enabled: !(!controller.fromPurchase &&
                                    controller.selectedPartyType != null &&
                                    controller.selectedPartyType != "2"),
                                decoration: InputDecoration(
                                  labelText: LangKeys.dealerPrice.tr,
                                  hintText: 'Ex. 1000',
                                ),
                                onChanged: (value) =>
                                    controller.calculatePartyDiscount(),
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
                            visible: controller.drawerSettings["price"]![
                                    "dealer_price"]! &&
                                controller.drawerSettings["price"]![
                                    "wholesale_price"]!,
                            child: RSizedBox(width: 16),
                          ),
                          Visibility(
                            visible: controller
                                .drawerSettings["price"]!["wholesale_price"]!,
                            child: Expanded(
                              child: TextFormField(
                                controller: controller.wholesalePriceController,
                                keyboardType: TextInputType.number,
                                enabled: !(!controller.fromPurchase &&
                                    controller.selectedPartyType != null &&
                                    controller.selectedPartyType != "4"),
                                decoration: InputDecoration(
                                  labelText: LangKeys.wholesalePrice.tr,
                                  hintText: 'Ex. 1000',
                                ),
                                inputFormatters: [
                                  AcnooInputNumberFormatter.commaSeparator,
                                ],
                                onTap: () => AcnooUtils.clearIfZero(
                                  controller.wholesalePriceController,
                                ),
                                onChanged: (value) =>
                                    controller.calculatePartyDiscount(),
                              ),
                            ),
                          ),
                        ],
                      ).marginOnly(bottom: 20),
                    ),

                    //Without Tax
                    /*   Visibility(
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
                              Expanded(child: RSizedBox())
                            ],
                          ),
                          const Gap(20),
                        ],
                      ),
                    ),
                  */

                    //Discount Sales Price
                    Visibility(
                      visible: controller.drawerSettings["price"]
                              ?["product_discount"] ??
                          false,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: controller.discountSalesPriceController,
                            keyboardType: TextInputType.number,
                            enabled: controller.fromPurchase,
                            decoration: InputDecoration(
                              labelText: LangKeys.discountSalePrice.tr,
                              hintText: 'Ex 30',
                              suffixIcon: Container(
                                margin: const EdgeInsets.all(8),
                                width: 136,
                                child: DropdownButton2(
                                  underline: RSizedBox(),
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
                                              LangKeys.percentage.tr,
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
                                      child: Text(LangKeys.percentage.tr),
                                      value: 'Percentage',
                                    ),
                                    DropdownMenuItem(
                                      child: Text(LangKeys.fixed.tr),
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
                            /*
                            validator: (value) {
                              if (value == null || value.isEmpty) return null;

                              final _isPercent = controller.selectedDiscountType
                                      ?.trim()
                                      .toLowerCase() !=
                                  'fixed';
                              final _discount =
                                  num.tryParse(value.removeComma) ?? 0;

                              if (_isPercent &&
                                  (_discount < 0 || _discount > 100)) {
                                return 'Percent discount should be between 0 and 100';
                              }

                              if (!_isPercent) {
                                final _salesPrice = num.tryParse(controller
                                        .salesPriceController
                                        .text
                                        .removeComma) ??
                                    0;
                                final _dealerPrice = num.tryParse(controller
                                        .dealerPriceController
                                        .text
                                        .removeComma) ??
                                    0;
                                final _wholesalePrice = num.tryParse(controller
                                        .wholesalePriceController
                                        .text
                                        .removeComma) ??
                                    0;

                                final _isMoreThanPrice = [
                                  _salesPrice,
                                  _dealerPrice,
                                  _wholesalePrice
                                ].any((price) => price < _discount);

                                if (_isMoreThanPrice) {
                                  return "Invalid discount amount";
                                }
                              }

                              return null;
                            },
                            */
                            inputFormatters: [
                              AcnooInputNumberFormatter.commaSeparator,
                            ],
                          ),
                          const RSizedBox(height: 20),
                        ],
                      ),
                    ),

                    //Description
                    Visibility(
                      visible: controller
                          .drawerSettings["item_info"]!["description"]!,
                      child: TextField(
                        maxLines: 3,
                        controller: controller.descriptionController,
                        decoration: InputDecoration(
                          labelText: 'Note',
                          hintText: 'Enter note',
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
    BuildContext context,
    AddItemsController controller, {
    bool isFree = false,
  }) async {
    if (controller.selectedProduct.value == null) {
      return showScaffoldToast(
        context: context,
        message: LangKeys.pleaseSelectAProductFirst.tr,
      );
    } else {
      var _slResult = await showDialog(
        context: context,
        builder: (popupContext) => controller.fromPurchase
            ? PurchaseProductSerialNoPopup(
                productName: controller.itemNameController.text,
                checkList: isFree
                    ? [
                        ...controller.availableSerial,
                        ...controller.selectedSerial
                      ]
                    : [
                        ...controller.availableFreeSerial,
                        ...controller.selectedFreeSerial
                      ],
                isFree: isFree,
                previousSerialNumbers: isFree
                    ? controller.availableFreeSerial
                    : controller.availableSerial,
                newlyAddedSerials: isFree
                    ? controller.selectedFreeSerial
                    : controller.selectedSerial,
                isEditMode: controller.isEditMode,
                onSave: (updatedSL) {
                  isFree
                      ? controller.selectedFreeSerial(updatedSL)
                      : controller.selectedSerial(updatedSL);
                  controller.update();
                },
              )
            : SaleProductSerialNoPopup(
                productName: controller.itemNameController.text,
                availableSerials: isFree
                    ? [
                        ...controller.availableFreeSerial.where(
                          (p0) => !controller.selectedSerial.contains(p0),
                        )
                      ]
                    : controller.availableSerial,
                selectedSerials: isFree
                    ? controller.selectedFreeSerial
                    : controller.selectedSerial,
                freeSerials: [
                  ...controller.availableFreeSerial.where(
                    (p0) => !controller.selectedFreeSerial.contains(p0),
                  )
                ],
                showFreeSL: !isFree,
                isEditMode: controller.isEditMode,
                onSave: (updatedSL) {
                  isFree
                      ? controller.selectedFreeSerial(updatedSL)
                      : controller.selectedSerial(updatedSL);
                  controller.update();
                },
              ),
      );

      if (_slResult != null && _slResult is int) {
        final _qty = _slResult.addCommaSeparator;
        if (isFree) {
          controller.freeQuantityController.text = _qty;
        } else {
          controller.quantityController.text = _qty;
        }
      }
    }
  }
}
