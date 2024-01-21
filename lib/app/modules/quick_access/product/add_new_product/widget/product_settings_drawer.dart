import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/add_new_product_controller.dart';

class ProductSettingsDrawer extends StatelessWidget {
  const ProductSettingsDrawer({Key? key, required this.controller});
  final AddNewProductController controller;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            //Title
            Container(
              padding: REdgeInsets.fromLTRB(16, 24, 16, 16),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AcnooAppColors.kLine,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Item Settings ',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax, fontWeight: FontWeight.w500),
                  ),
                  InkWell(
                    onTap: () => Get.close(1),
                    child: Icon(Icons.close),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: REdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Items Section
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Items Section',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller.drawerSettings['Items Section']!
                                    .entries.length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings['Items Section']!.keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings['Items Section']!.values
                                      .toList()[index]
                                      .value,
                                  onChanged: (value) {
                                    controller
                                        .drawerSettings['Items Section']!.values
                                        .toList()[index]
                                        .value = value;
                                    controller.update();
                                  },
                                ),
                              ),

                              //Barcode Scanner Type
                              Visibility(
                                visible: controller
                                    .drawerSettings['Items Section']![
                                        'Barcode scanning for items']!
                                    .value,
                                child: Container(
                                  padding: REdgeInsets.symmetric(vertical: 12),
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
                                      Text(
                                        'Select barcode scanner type',
                                        style: AcnooTextStyle.kSubtitleText
                                            .copyWith(fontSize: 16.spMax),
                                      ),
                                      RSizedBox(height: 12),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: controller.barcodeScannerType
                                            .map(
                                              (e) => Row(
                                                children: [
                                                  RSizedBox(
                                                    height: 18,
                                                    width: 18,
                                                    child: Obx(
                                                      () => Radio<String>(
                                                        value: e,
                                                        groupValue: controller
                                                            .selectedBarcodeScannerType
                                                            .value,
                                                        onChanged: (value) {
                                                          controller
                                                              .selectedBarcodeScannerType
                                                              .value = value!;
                                                        },
                                                      ),
                                                    ),
                                                  ),
                                                  RSizedBox(width: 10),
                                                  Text(
                                                    e,
                                                    style: AcnooTextStyle
                                                        .kSubtitleText
                                                        .copyWith(
                                                            fontSize: 15.spMax),
                                                  ),
                                                ],
                                              ),
                                            )
                                            .toList(),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Items Stock
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Items Stock',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller.drawerSettings['Items Stock']!
                                    .entries.length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings['Items Stock']!.keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings['Items Stock']!.values
                                      .toList()[index]
                                      .value,
                                  onChanged: (value) {
                                    controller
                                        .drawerSettings['Items Stock']!.values
                                        .toList()[index]
                                        .value = value;
                                    controller.update();
                                  },
                                ),
                              ),
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Items Variation
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Items Variation',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller.drawerSettings['Items Variation']!
                                    .entries.length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings['Items Variation']!.keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings['Items Variation']!.values
                                      .toList()[index]
                                      .value,
                                  onChanged: (value) {
                                    controller
                                        .drawerSettings['Items Variation']!
                                        .values
                                        .toList()[index]
                                        .value = value;
                                    controller.update();
                                  },
                                ),
                              ),
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Items Price
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Items Price',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller.drawerSettings['Items Price']!
                                    .entries.length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings['Items Price']!.keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings['Items Price']!.values
                                      .toList()[index]
                                      .value,
                                  onChanged: (value) {
                                    controller
                                        .drawerSettings['Items Price']!.values
                                        .toList()[index]
                                        .value = value;
                                    controller.update();
                                  },
                                ),
                              ),
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Taxes & Discount
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Taxes & Discount',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller.drawerSettings['Taxes & Discount']!
                                    .entries.length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings['Taxes & Discount']!.keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings['Taxes & Discount']!
                                      .values
                                      .toList()[index]
                                      .value,
                                  onChanged: (value) {
                                    controller
                                        .drawerSettings['Taxes & Discount']!
                                        .values
                                        .toList()[index]
                                        .value = value;
                                    controller.update();
                                  },
                                ),
                              ),
                            ],
                          ),
                          RSizedBox(height: 24),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
