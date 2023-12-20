import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../widgets/constants.dart';
import '../../../../../widgets/helper_widgets/acnoo_dropdown_suffix.dart';
import '../controllers/add_new_product_controller.dart';

class PricingTab extends StatelessWidget {
  const PricingTab({super.key, required this.controller});

  final AddNewProductController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Product Purchase Price
          Visibility(
            visible: controller
                .drawerSettings['Items Price']!['Purchase Price']!.value,
            child: TextFormField(
              controller: controller.purchasePriceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Purchase Price*',
                hintText: 'Enter Purchase Price',
                suffixIcon: Visibility(
                  visible: controller
                      .drawerSettings['Taxes & Discount']![
                          'Purchase Price Tax']!
                      .value,
                  child: ObxValue(
                    (selected) => AcnooDropdownSuffix<String?>(
                      value: selected.value,
                      items: [
                        DropdownMenuItem(
                            child: Text('With Tax'), value: 'With Tax'),
                        DropdownMenuItem(
                          child: Text('Without Tax'),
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
                FilteringTextInputFormatter.digitsOnly,
              ],
            ).marginOnly(bottom: 20),
          ),

          // Product Sales Price
          Visibility(
            visible:
                controller.drawerSettings['Items Price']!['Sale Price']!.value,
            child: TextFormField(
              controller: controller.salesPriceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Sales Price*',
                hintText: 'Enter Sales Price',
                suffixIcon: Visibility(
                  visible: controller
                      .drawerSettings['Taxes & Discount']!['Sale Price Tax']!
                      .value,
                  child: ObxValue(
                    (selected) => AcnooDropdownSuffix<String?>(
                      value: selected.value,
                      items: [
                        DropdownMenuItem(
                            child: Text('With Tax'), value: 'With Tax'),
                        DropdownMenuItem(
                          child: Text('Without Tax'),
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
                // FilteringTextInputFormatter.digitsOnly,
                RangeInputFormatter(),
              ],
            ).marginOnly(bottom: 20),
          ),

          // Product Discount Sales Price
          Visibility(
            visible: controller
                .drawerSettings['Items Price']!['Discount Sales Price']!.value,
            child: TextFormField(
              controller: controller.discountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Discount',
                hintText: 'Enter Discount',
                suffixIcon: ObxValue(
                  (selected) => AcnooDropdownSuffix<String?>(
                    value: selected.value,
                    items: [
                      DropdownMenuItem(
                          child: Text('Percentage'), value: 'Percentage'),
                      DropdownMenuItem(
                        child: Text('Fixed'),
                        value: 'Fixed',
                      ),
                    ],
                    onChanged: (value) {
                      selected.value = value;
                    },
                  ).marginAll(8),
                  controller.selectedDiscountType,
                ),
                suffixIconConstraints: BoxConstraints.loose(
                  Size(136 + 8, 40 + 8),
                ),
                counterText: '',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) return null;

                final isFixed =
                    controller.selectedDiscountType.value == "Fixed";
                final salesPrice =
                    num.tryParse(controller.salesPriceController.text) ?? 0;
                final inputAmount = num.tryParse(value);

                if (inputAmount == null) {
                  return "Invalid input. Please enter a valid number.";
                }

                if (isFixed && inputAmount > salesPrice) {
                  return "Invalid Discount Price";
                } else if (!isFixed && (inputAmount < 0 || inputAmount > 100)) {
                  return "Invalid Discount Percent";
                }

                return null;
              },
              maxLength:
                  controller.selectedDiscountType.value == "Fixed" ? null : 3,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
            ).marginOnly(bottom: 20),
          ),

          // Dealer Price
          Visibility(
            visible: controller
                .drawerSettings['Items Price']!['Dealer Price']!.value,
            child: TextFormField(
              controller: controller.dealerPriceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Dealer Price',
                hintText: 'Enter Sales Price',
                suffixIcon: Visibility(
                  visible: controller
                      .drawerSettings['Taxes & Discount']!['Dealer Price Tax']!
                      .value,
                  child: ObxValue(
                    (selected) => AcnooDropdownSuffix<String?>(
                      value: selected.value,
                      items: [
                        DropdownMenuItem(
                            child: Text('With Tax'), value: 'With Tax'),
                        DropdownMenuItem(
                          child: Text('Without Tax'),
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
                FilteringTextInputFormatter.digitsOnly,
              ],
            ).marginOnly(bottom: 20),
          ),

          // Add Wholesale Price premium button
          InkWell(
            onTap: () {
              controller.drawerSettings['Items Price']!['Wholesale Price']!
                      .value =
                  !controller
                      .drawerSettings['Items Price']!['Wholesale Price']!.value;
              // controller.update();
            },
            child: Row(
              children: [
                Icon(
                  Icons.add_circle_outline,
                  color: AcnooAppColors.kPrimary,
                ),
                RSizedBox(width: 8),
                Text(
                  'Add Wholesale Price',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AcnooAppColors.kPrimary,
                  ),
                ),
                RSizedBox(width: 8),
                Container(
                  height: 24.h,
                  width: 24.h,
                  padding: REdgeInsets.symmetric(horizontal: 4, vertical: 6),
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
            visible: controller
                .drawerSettings['Items Price']!['Wholesale Price']!.value,
            child: TextFormField(
              controller: controller.wholeSalePriceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Wholesale Price',
                hintText: 'Enter Wholesale Price',
                suffixIcon: Visibility(
                  visible: controller
                      .drawerSettings['Taxes & Discount']![
                          'Wholesale Price Tax']!
                      .value,
                  child: ObxValue(
                    (selected) => AcnooDropdownSuffix<String?>(
                      value: selected.value,
                      items: [
                        DropdownMenuItem(
                            child: Text('With Tax'), value: 'With Tax'),
                        DropdownMenuItem(
                          child: Text('Without Tax'),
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
                FilteringTextInputFormatter.digitsOnly,
              ],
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

class RangeInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    // Assume that the input is empty or starts with 0
    if (newValue.text.isEmpty || newValue.text == "0") {
      return newValue;
    }

    // Parse the input value
    int value = int.tryParse(newValue.text) ?? 0;

    // Ensure the value is within the desired range (0-100)
    value = value.clamp(0, 100);

    // Convert the value back to a string
    String newText = value.toString();

    // Return the updated text value
    return newValue.copyWith(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}
