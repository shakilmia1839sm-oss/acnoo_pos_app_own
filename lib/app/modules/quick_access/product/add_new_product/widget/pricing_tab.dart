part of '../views/add_new_product_new_view.dart';

class PricingTab extends StatelessWidget {
  const PricingTab({
    super.key,
    required this.controller,
  });

  final AddNewProductController controller;

  @override
  Widget build(BuildContext context) {
    final _screenHP = 12.0;
    final _screenVP = 20.0;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: _screenHP,
        vertical: _screenVP,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Product Purchase Price
          TextFormField(
            controller: controller.purchasePriceController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: LangKeys.purchasePrice.tr,
              hintText: LangKeys.enterPurchasePrice.tr,
              suffixIcon: Visibility(
                visible: controller
                    .drawerSettings['taxes_discount']!['purchase_price_tax']!,
                child: ObxValue(
                  (selected) => AcnooDropdownSuffix<String?>(
                    value: selected.value,
                    items: [
                      DropdownMenuItem(
                          child: Text(LangKeys.withTax.tr), value: 'With Tax'),
                      DropdownMenuItem(
                        child: Text(LangKeys.withOutTax.tr),
                        value: 'Without Tax',
                      ),
                    ],
                    onChanged: (value) {
                      selected.value = value;
                    },
                  ).marginAll(8),
                  controller.selectedPurchasePrice,
                ),
              ),
              suffixIconConstraints: BoxConstraints.loose(
                Size(136 + 8, 40 + 8),
              ),
            ),
            inputFormatters: [
              AcnooInputNumberFormatter.commaSeparator,
            ],
            onTap: () =>
                AcnooUtils.clearIfZero(controller.purchasePriceController),
          ).marginOnly(bottom: 20),

          // Product Sales Price
          TextFormField(
            controller: controller.salesPriceController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: LangKeys.salePrices.tr,
              hintText: LangKeys.enterSalePrice.tr,
              suffixIcon: Visibility(
                visible: controller
                    .drawerSettings["taxes_discount"]!["sale_price_tax"]!,
                child: ObxValue(
                  (selected) => AcnooDropdownSuffix<String?>(
                    value: selected.value,
                    items: [
                      DropdownMenuItem(
                          child: Text(LangKeys.withTax.tr), value: 'With Tax'),
                      DropdownMenuItem(
                        child: Text(LangKeys.withOutTax.tr),
                        value: 'Without Tax',
                      ),
                    ],
                    onChanged: (value) {
                      selected.value = value;
                    },
                  ).marginAll(8),
                  controller.selectedSalesPrice,
                ),
              ),
              suffixIconConstraints: BoxConstraints.loose(
                Size(136 + 8, 40 + 8),
              ),
            ),
            inputFormatters: [
              AcnooInputNumberFormatter.commaSeparator,
            ],
            onTap: () =>
                AcnooUtils.clearIfZero(controller.salesPriceController),
          ).marginOnly(bottom: 20),

          // Product Discount Sales Price
          Visibility(
            visible: controller.drawerSettings["price"]!["product_discount"]!,
            child: TextFormField(
                controller: controller.discountController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: LangKeys.discount.tr,
                  hintText: LangKeys.enterDiscount.tr,
                  suffixIcon: ObxValue(
                    (selected) => AcnooDropdownSuffix<String?>(
                      value: selected.value,
                      items: [
                        DropdownMenuItem(
                            child: Text(LangKeys.percentage.tr), value: 'Percentage'),
                        DropdownMenuItem(
                          child: Text(LangKeys.fixed.tr),
                          value: 'Fixed',
                        ),
                      ],
                      onChanged: (value) {
                        selected.value = value;
                        controller.discountController.clear();
                        controller.update();
                      },
                    ).marginAll(8),
                    controller.selectedDiscountType,
                  ),
                  suffixIconConstraints: BoxConstraints.loose(
                    Size(136 + 8, 40 + 8),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return null;
                  final _isFixed =
                      controller.selectedDiscountType.value?.toLowerCase() ==
                          'fixed';

                  final _discount = num.tryParse(value.removeComma) ?? 0;

                  final _salePrice = num.tryParse(
                        controller.salesPriceController.text.removeComma,
                      ) ??
                      0;

                  if (_isFixed && (_salePrice < _discount)) {
                    return "Discount cannot be greater than sale price";
                  } else if (!_isFixed && (_discount < 0 || _discount > 100)) {
                    return "Invalid discount amount";
                  }

                  return null;
                },
                inputFormatters:
                    controller.selectedDiscountType.value == "Fixed"
                        ? [AcnooInputNumberFormatter.commaSeparator]
                        : [AcnooInputNumberFormatter.percentSeparator],
                onTap: () {
                  AcnooUtils.clearIfZero(controller.discountController);
                }).marginOnly(bottom: 20),
          ),

          // Dealer Price
          Visibility(
            visible: controller.drawerSettings["price"]!["dealer_price"]!,
            child: TextFormField(
              controller: controller.dealerPriceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: LangKeys.dealerPrice.tr,
                hintText: LangKeys.enterDealerPrice.tr,
                suffixIcon: Visibility(
                  visible: controller
                      .drawerSettings['taxes_discount']!['sale_price_tax']!,
                  child: ObxValue(
                    (selected) => AcnooDropdownSuffix<String?>(
                      value: selected.value,
                      items: [
                        DropdownMenuItem(
                            child: Text(LangKeys.withTax.tr), value: 'With Tax'),
                        DropdownMenuItem(
                          child: Text(LangKeys.withOutTax.tr),
                          value: 'Without Tax',
                        ),
                      ],
                      onChanged: (value) {
                        selected.value = value;
                      },
                    ).marginAll(8),
                    controller.selectedSalesPrice,
                  ),
                ),
                suffixIconConstraints: BoxConstraints.loose(
                  Size(136 + 8, 40 + 8),
                ),
              ),
              inputFormatters: [
                AcnooInputNumberFormatter.commaSeparator,
              ],
              onTap: () =>
                  AcnooUtils.clearIfZero(controller.dealerPriceController),
            ).marginOnly(bottom: 20),
          ),

          // Add Wholesale Price premium button
          InkWell(
            onTap: () {
              controller.drawerSettings["price"]!["wholesale_price"] =
                  !controller.drawerSettings["price"]!["wholesale_price"]!;
              controller.update();
            },
            child: Row(
              children: [
                Icon(
                  Icons.add_circle_outline,
                  color: AcnooAppColors.kPrimary,
                ),
                SizedBox(width: 8),
                Text(
                  LangKeys.addWholeSalePrice.tr,
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AcnooAppColors.kPrimary,
                  ),
                ),
                SizedBox(width: 8),
                Container(
                  height: 24,
                  width: 24,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 6,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: AcnooAppColors.k05.withOpacity(0.20),
                      shape: BoxShape.circle),
                  child: Image.asset(
                      'assets/images/acnoo_assets/premium_crown.png'),
                )
              ],
            ),
          ),
          const Gap(16),

          // Wholesale Price
          Visibility(
            visible: controller.drawerSettings["price"]!["wholesale_price"]!,
            child: TextFormField(
              controller: controller.wholeSalePriceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: LangKeys.wholesalePrice.tr,
                hintText: LangKeys.enterWholesalePrice.tr,
                suffixIcon: Visibility(
                  visible: controller
                      .drawerSettings['taxes_discount']!["sale_price_tax"]!,
                  child: ObxValue(
                    (selected) => AcnooDropdownSuffix<String?>(
                      value: selected.value,
                      items: [
                        DropdownMenuItem(
                            child: Text(LangKeys.withTax.tr), value: 'With Tax'),
                        DropdownMenuItem(
                          child: Text(LangKeys.withOutTax.tr),
                          value: 'Without Tax',
                        ),
                      ],
                      onChanged: (value) {
                        selected.value = value;
                      },
                    ).marginAll(8),
                    controller.selectedSalesPrice,
                  ),
                ),
                suffixIconConstraints: BoxConstraints.loose(
                  Size(136 + 8, 40 + 8),
                ),
              ),
              inputFormatters: [
                AcnooInputNumberFormatter.commaSeparator,
              ],
              onTap: () =>
                  AcnooUtils.clearIfZero(controller.wholeSalePriceController),
            ).marginOnly(bottom: 20),
          ),

          // Tax Rate
          // Visibility(
          //   visible: controller
          //       .drawerSettings['Taxes & Discount']!['Tax Rate']!.value,
          //   child: DropdownButtonFormField2(
          //     style: AcnooDropdownStyle.textStyle,
          //     iconStyleData: AcnooDropdownStyle.iconStyle,
          //     buttonStyleData: AcnooDropdownStyle.buttonStyle,
          //     dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
          //     menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
          //     decoration: InputDecoration(
          //       labelText: 'Tax Rate',
          //       hintText: 'None',
          //     ),
          //     items: [],
          //   ),
          // )
        ],
      ),
    );
  }
}
