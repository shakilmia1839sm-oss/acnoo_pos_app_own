import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:unicons/unicons.dart';

import '../../../../../widgets/constants.dart';
import '../controllers/add_new_product_controller.dart';

class PricingTab extends StatelessWidget {
  const PricingTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewProductController>(
      init: AddNewProductController(),
      builder: (controller) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          //Purchase Price
          Visibility(
            visible: controller
                .drawerSettings['Items Price']!['Purchase Price']!.value,
            child: Column(
              children: [
                TextFormField(
                  controller: controller.purchasePriceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Purchase Price',
                    hintText: 'Ex 30',
                    suffixIcon: controller
                            .drawerSettings['Taxes & Discount']![
                                'Purchase Price Tax']!
                            .value
                        ? Container(
                            margin: REdgeInsets.all(8),
                            width: 136.w,
                            child: DropdownButton2(
                              underline: SizedBox(),
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                  color: AcnooAppColors.kParagraphColor),
                              customButton: Container(
                                padding: REdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                    color:
                                        AcnooAppColors.k03.withOpacity(0.10)),
                                alignment: Alignment.center,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Without Tax',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 12.spMax,
                                        fontWeight: FontWeight.w500,
                                        color: AcnooAppColors.kParagraphColor,
                                      ),
                                    ),
                                    Icon(UniconsLine.angle_down)
                                  ],
                                ),
                              ),
                              items: [
                                DropdownMenuItem(
                                  child: Text('With Tax'),
                                  value: 'With Tax',
                                ),
                                DropdownMenuItem(
                                  child: Text('Without Tax'),
                                  value: 'Without Tax',
                                ),
                              ],
                              onChanged: (value) {},
                            ),
                          )
                        : null,
                  ),
                ),
                RSizedBox(height: 20),
              ],
            ),
          ),

          //Sale Price
          Visibility(
            visible:
                controller.drawerSettings['Items Price']!['Sale Price']!.value,
            child: Column(
              children: [
                TextFormField(
                  controller: controller.salesPriceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Sale Price',
                    hintText: 'Ex 30',
                    suffixIcon: controller
                            .drawerSettings['Taxes & Discount']![
                                'Sale Price Tax']!
                            .value
                        ? Container(
                            margin: REdgeInsets.all(8),
                            width: 136.w,
                            child: DropdownButton2(
                              underline: SizedBox(),
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                  color: AcnooAppColors.kParagraphColor),
                              customButton: Container(
                                padding: REdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                    color:
                                        AcnooAppColors.k03.withOpacity(0.10)),
                                alignment: Alignment.center,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Without Tax',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 12.spMax,
                                        fontWeight: FontWeight.w500,
                                        color: AcnooAppColors.kParagraphColor,
                                      ),
                                    ),
                                    Icon(UniconsLine.angle_down)
                                  ],
                                ),
                              ),
                              items: [
                                DropdownMenuItem(
                                  child: Text('With Tax'),
                                  value: 'With Tax',
                                ),
                                DropdownMenuItem(
                                  child: Text('Without Tax'),
                                  value: 'Without Tax',
                                ),
                              ],
                              onChanged: (value) {},
                            ),
                          )
                        : null,
                  ),
                ),
                RSizedBox(height: 20),
              ],
            ),
          ),

          //Discount Sales Price
          Visibility(
            visible: controller
                .drawerSettings['Items Price']!['Discount Sales Price']!.value,
            child: Column(
              children: [
                TextFormField(
                  controller: controller.discountSalesPriceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Discount Sales Price',
                    hintText: 'Ex 30',
                    suffixIcon: Container(
                      margin: REdgeInsets.all(8),
                      width: 136.w,
                      child: DropdownButton2(
                        underline: SizedBox(),
                        style: AcnooTextStyle.kSubtitleText
                            .copyWith(color: AcnooAppColors.kParagraphColor),
                        customButton: Container(
                          padding: REdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                              color: AcnooAppColors.k03.withOpacity(0.10)),
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                controller.selectedDiscountType ?? 'Percentage',
                                style: AcnooTextStyle.kSubtitleText.copyWith(
                                  fontSize: 12.spMax,
                                  fontWeight: FontWeight.w500,
                                  color: AcnooAppColors.kParagraphColor,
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
                        value: controller.selectedDiscountType ?? 'Percentage',
                        onChanged: (value) {
                          controller.selectedDiscountType = value;
                          controller.update();
                        },
                      ),
                    ),
                  ),
                ),
                RSizedBox(height: 20),
              ],
            ),
          ),

          //Dealer Price
          Visibility(
            visible: controller
                .drawerSettings['Items Price']!['Discount Sales Price']!.value,
            child: Column(
              children: [
                TextFormField(
                  controller: controller.dealerPriceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Dealer Price',
                    hintText: 'Ex 30',
                    suffixIcon: controller
                            .drawerSettings['Taxes & Discount']![
                                'Dealer Price Tax']!
                            .value
                        ? Container(
                            margin: REdgeInsets.all(8),
                            width: 136.w,
                            child: DropdownButton2(
                              underline: SizedBox(),
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                  color: AcnooAppColors.kParagraphColor),
                              customButton: Container(
                                padding: REdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: AcnooAppColors.k03.withOpacity(0.10),
                                ),
                                alignment: Alignment.center,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Without Tax',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 12.spMax,
                                        fontWeight: FontWeight.w500,
                                        color: AcnooAppColors.kParagraphColor,
                                      ),
                                    ),
                                    Icon(UniconsLine.angle_down)
                                  ],
                                ),
                              ),
                              items: [
                                DropdownMenuItem(
                                  child: Text('With Tax'),
                                  value: 'With Tax',
                                ),
                                DropdownMenuItem(
                                  child: Text('Without Tax'),
                                  value: 'Without Tax',
                                ),
                              ],
                              onChanged: (value) {},
                            ),
                          )
                        : null,
                  ),
                ),
                RSizedBox(height: 20),
              ],
            ),
          ),

          //Add Wholesale Price
          InkWell(
            onTap: () {
              controller.drawerSettings['Items Price']!['Wholesale Price']!
                      .value =
                  !controller
                      .drawerSettings['Items Price']!['Wholesale Price']!.value;
              controller.update();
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
          RSizedBox(height: 20),

          //Whole sales Price
          Visibility(
            visible: controller
                .drawerSettings['Items Price']!['Wholesale Price']!.value,
            child: Column(
              children: [
                TextFormField(
                  controller: controller.wholeSalePriceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Wholesale Price',
                    hintText: 'Ex 30',
                    suffixIcon: controller
                            .drawerSettings['Taxes & Discount']![
                                'Wholesale Price Tax']!
                            .value
                        ? Container(
                            margin: REdgeInsets.all(8),
                            width: 136.w,
                            child: DropdownButton2(
                              underline: SizedBox(),
                              style: AcnooTextStyle.kSubtitleText.copyWith(
                                  color: AcnooAppColors.kParagraphColor),
                              customButton: Container(
                                padding: REdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: AcnooAppColors.k03.withOpacity(0.10),
                                ),
                                alignment: Alignment.center,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Without Tax',
                                      style:
                                          AcnooTextStyle.kSubtitleText.copyWith(
                                        fontSize: 12.spMax,
                                        fontWeight: FontWeight.w500,
                                        color: AcnooAppColors.kParagraphColor,
                                      ),
                                    ),
                                    Icon(UniconsLine.angle_down)
                                  ],
                                ),
                              ),
                              items: [
                                DropdownMenuItem(
                                  child: Text('With Tax'),
                                  value: 'With Tax',
                                ),
                                DropdownMenuItem(
                                  child: Text('Without Tax'),
                                  value: 'Without Tax',
                                ),
                              ],
                              onChanged: (value) {},
                            ),
                          )
                        : null,
                  ),
                ),
                RSizedBox(height: 20),
              ],
            ),
          ),

          //Tax Rate
          Visibility(
            visible: controller
                .drawerSettings['Taxes & Discount']!['Tax Rate']!.value,
            child: DropdownButtonFormField2(
              decoration: InputDecoration(
                labelText: 'Tax Rate',
                hintText: 'None',
              ),
              style: AcnooTextStyle.kSubtitleText
                  .copyWith(color: AcnooAppColors.k02),
              iconStyleData: IconStyleData(icon: Icon(UniconsLine.angle_down)),
              dropdownStyleData: DropdownStyleData(
                width: 366.w,
                maxHeight: 300.h,
              ),
              items: [],
              onChanged: (value) {},
            ),
          ),
        ],
      ),
    );
  }
}
