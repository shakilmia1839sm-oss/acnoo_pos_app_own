import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/add_sales_controller.dart';

class AddSalesSettingsDrawer extends StatelessWidget {
  const AddSalesSettingsDrawer({Key? key, required this.controller})
      : super(key: key);
  final AddSalesController controller;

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
                    'Settings',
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
                      padding: REdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Transaction Header
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Transaction Header',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller.drawerSettings['Transaction Header']!
                                    .entries.length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings['Transaction Header']!
                                      .keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings['Transaction Header']!
                                      .values
                                      .toList()[index]
                                      .value,
                                  onChanged: (value) {
                                    controller
                                        .drawerSettings['Transaction Header']!
                                        .values
                                        .toList()[index]
                                        .value = value;
                                    controller.update();
                                  },
                                ),
                              )
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Item Section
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
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Taxes, Discount & Total
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Taxes, Discount & Total',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller
                                    .drawerSettings['Taxes, Discount & Total']!
                                    .entries
                                    .length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings[
                                          'Taxes, Discount & Total']!
                                      .keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings[
                                          'Taxes, Discount & Total']!
                                      .values
                                      .toList()[index]
                                      .value,
                                  onChanged: (value) {
                                    controller
                                        .drawerSettings[
                                            'Taxes, Discount & Total']!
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

                          //Loan
                          Visibility(
                            visible: controller.selectedPaymentType == 5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  color: Color(0xffDFE7FF),
                                  padding: REdgeInsets.symmetric(horizontal: 4),
                                  child: Text(
                                    'Loan',
                                    style:
                                        AcnooTextStyle.kSubtitleText.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                RSizedBox(height: 4),
                                ...List.generate(
                                  controller
                                      .drawerSettings['Loan']!.entries.length,
                                  (index) => BuildToggleRow(
                                    title: controller
                                        .drawerSettings['Loan']!.keys
                                        .toList()[index],
                                    value: controller
                                        .drawerSettings['Loan']!.values
                                        .toList()[index]
                                        .value,
                                    onChanged: (value) {
                                      controller.drawerSettings['Loan']!.values
                                          .toList()[index]
                                          .value = value;
                                      controller.update();
                                    },
                                  ),
                                ),
                              ],
                            ),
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
