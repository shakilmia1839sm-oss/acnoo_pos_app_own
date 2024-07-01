import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:readmore/readmore.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../../core/helpers/extensions.dart';
import '../../../../../data/products/products/products_model.dart' as productModel;
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/product_details_controller.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductDetailsController>(
      init: ProductDetailsController(),
      builder: (controller) => LayoutBuilder(
        builder: (context, constraints) {
          final _size = constraints.biggest;
          return Scaffold(
            appBar: AppBar(
              title:  Text(LangKeys.productDetails.tr),
              actions: [
                IconButton(
                  onPressed: () async =>
                      await Get.toNamed('/add-new-product', arguments: {
                    "isEditMode": true,
                    "editProductValue": controller.product,
                  })?.then(
                    (value) {
                      if (value != null && value is productModel.Product) {
                        controller.product = value;
                        controller.assignProductInfo(value);
                        controller.update();
                      }
                    },
                  ),
                  icon: Icon(IconlyBold.edit),
                ),
                IconButton(
                  onPressed: () => Get.dialog(
                    ShowRemoveAlert(
                      msg: LangKeys.areYouSureYouWantToDeleteThisProduct.tr,
                      onCancel: () => Get.close(1),
                      onYes: () {
                        Get.close(1);
                        controller.deleteProduct(
                          controller.product.id!,
                        );
                      },
                    ),
                  ),
                  icon: Icon(IconlyBold.delete),
                )
              ],
            ),
            body: AcnooScaffoldContainer(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: REdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Basic Info
                    DecoratedBox(
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: AcnooAppColors.kLine,
                          ),
                        ),
                      ),
                      child: ListTile(
                        contentPadding: REdgeInsets.fromLTRB(0, 0, 0, 8),
                        visualDensity: VisualDensity(
                          horizontal: -4,
                          vertical: -4,
                        ),
                        title: Text(controller.product.name ?? 'N/A'),
                        titleTextStyle: Theme.of(context).textTheme.titleLarge,
                        subtitle: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Product Category [showing if avaiablable]
                            if (controller.product.productCategory?.name !=
                                null)
                              Expanded(
                                flex: 8,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        '${LangKeys.category.tr}: ',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: AcnooAppColors
                                                  .kParagraphColor,
                                            ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        controller.product.productCategory
                                                ?.name ??
                                            'N/A',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            // Item Code [showing if avaiablable]
                            if (controller.product.skuCode != null)
                              Flexible(
                                flex: 7,
                                child: Text.rich(
                                  TextSpan(
                                    text: '${LangKeys.itemCode.tr}: ',
                                    children: [
                                      TextSpan(
                                        text: controller.product.skuCode,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      )
                                    ],
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AcnooAppColors.kParagraphColor,
                                        ),
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ).marginOnly(bottom: 8.h),

                    // Product Details
                    ...controller.productDetails.entries.map(
                      (_pdetails) => _pdetails.value == null
                          ? SizedBox.shrink()
                          : __buildInfoRow(
                              context,
                              key: _pdetails.key,
                              value: _pdetails.value,
                              valueStyle:
                                  _pdetails.key.toLowerCase() != "total value"
                                      ? null
                                      : Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: AcnooAppColors.kPrimary,
                                            fontWeight: FontWeight.w500,
                                          ),
                            ),
                    ),

                    // Product Description
                    Text(
                      LangKeys.description.tr,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    ReadMoreText(
                      controller.product.description ?? '',
                      trimLines: 3,
                      trimMode: TrimMode.Line,
                      trimExpandedText: ' ${LangKeys.showLess.tr}',
                      trimCollapsedText: LangKeys.readMore.tr,
                      moreStyle:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AcnooAppColors.kPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                      lessStyle:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AcnooAppColors.kPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AcnooAppColors.kParagraphColor,
                          ),
                    ).marginOnly(bottom: 8.fHeight(_size)),

                    // Product Stocks
                    Text(
                      '${LangKeys.productStock.tr} (${(controller.product.productStocks?.length ?? 0).addCommaSeparator})',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                    ).marginOnly(bottom: 8.h),

                    // Stock List
                    if (controller.product.productStocks != null)
                      Column(
                        children: [
                          ...controller.product.productStocks!.map(
                            (_pStock) => __buildStockTile(
                              context,
                              variation: _pStock,
                            ),
                          ),
                        ],
                      )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget __buildStockTile(
    BuildContext context, {
    productModel.ProductStock? variation,

    //------------------Visibility Props------------------//
    bool hasColor = true,
    bool hasSize = true,
    bool hasWeight = true,
    bool hasCapacity = true,
    bool hasType = true,
    bool hasFreeQty = true,
    bool hasLowQty = true,
    //------------------Visibility Props------------------//
  }) {
    if (variation == null) return SizedBox.shrink();
    Map<String, String?> _variationData = {
      if (hasColor) LangKeys.color.tr: variation.color?.name,
      if (hasSize) LangKeys.size.tr: variation.size?.name,
      if (hasWeight) LangKeys.weight: variation.weight?.name,
      if (hasCapacity) LangKeys.capacity: variation.capacity?.name,
      if (hasType) LangKeys.type.tr: variation.type?.name,
      LangKeys.quantity.tr: variation.quantity?.addCommaSeparator,
      if (hasFreeQty) LangKeys.freeQty.tr: variation.freeQuantity?.addCommaSeparator,
      if (hasLowQty) LangKeys.lowQuantity.tr: variation.lowQuantity?.addCommaSeparator,
      if (variation.warehouseId != null) LangKeys.wareHouse.tr: variation.warehouse?.name,
    };
    Map<String, String?> _priceData = {
      LangKeys.purchase.tr:
          "${AcnooUtils.businessCurrency}${(variation.purchasePrice ?? 0).addCommaSeparator}",
      LangKeys.sales.tr:
          "${AcnooUtils.businessCurrency}${(variation.unitPrice ?? 0).addCommaSeparator}",
      LangKeys.wholeSale.tr:
          "${AcnooUtils.businessCurrency}${(variation.wholesalePrice ?? 0).addCommaSeparator}",
      LangKeys.dealer.tr:
          "${AcnooUtils.businessCurrency}${(variation.dealerPrice ?? 0).addCommaSeparator}",
      LangKeys.discount.tr: variation.discountType?.trim().toLowerCase() == 'fixed'
          ? "${AcnooUtils.businessCurrency}${(variation.discount ?? 0).addCommaSeparator}"
          : "${(variation.discountInPercent ?? 0).addCommaSeparator}%",
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        // final _size = constraints.biggest;

        final _keyStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AcnooAppColors.kParagraphColor,
              fontSize: 14.sp,
            );
        final _valueStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AcnooAppColors.k02,
              fontSize: 14.sp,
            );

        return Container(
          padding: REdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: AcnooAppColors.kLine,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Variation Info
              Expanded(
                flex: 12,
                child: Column(
                  children: [
                    ..._variationData.entries.map(
                      (e) => e.value == null
                          ? SizedBox.shrink()
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 4,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(e.key, style: _keyStyle),
                                      Text(" : ", style: _keyStyle),
                                    ],
                                  ),
                                ),
                                const RSizedBox(width: 2),
                                Flexible(
                                  flex: 3,
                                  child: Text(e.value!, style: _valueStyle),
                                ),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 2),

              // Pricing Info
              Expanded(
                flex: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ..._priceData.entries.map(
                      (e) => e.value == null
                          ? SizedBox.shrink()
                          : Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Flexible(
                                  flex: 4,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(e.key, style: _keyStyle),
                                      Text(' : ', style: _keyStyle),
                                    ],
                                  ),
                                ),
                                Flexible(
                                  flex: 3,
                                  child: Text(
                                    e.value!,
                                    textAlign: TextAlign.end,
                                    style: _valueStyle?.copyWith(
                                      color: switch (e.key.toLowerCase()) {
                                        'discount' => AcnooAppColors.k05,
                                        _ => null,
                                      },
                                    ),
                                  ),
                                )
                              ],
                            ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget __buildInfoRow(
    BuildContext context, {
    required String key,
    String? value,
    TextStyle? valueStyle,
  }) {
    final _textStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AcnooAppColors.kParagraphColor,
        );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          flex: 7,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(key, style: _textStyle),
              Text(' : ', style: _textStyle),
            ],
          ),
        ),
        Expanded(
          flex: 14,
          child: Text(value ?? 'N/A', style: valueStyle ?? _textStyle),
        ),
      ],
    ).marginSymmetric(vertical: 3.h);
  }
}
