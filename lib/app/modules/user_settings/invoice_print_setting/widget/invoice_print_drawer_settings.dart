import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../data/invoice_print_model.dart' as settings;
import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../controllers/invoice_print_setting_controller.dart';

class InvoicePrintDrawerSettings extends StatelessWidget {
  const InvoicePrintDrawerSettings({Key? key, required this.controller})
      : super(key: key);

  final InvoicePrintSettingController controller;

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
                    'Invoice Setting',
                    style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 16.spMax, fontWeight: FontWeight.w500),
                  ),
                  InkWell(
                    onTap: () {
                      var data = settings.InvoicePrintModel(
                          action: settings.Action(
                            print: controller.drawerSettings['Action']!['Print']!.value,
                            share: controller.drawerSettings['Action']!['Pos Print']!.value,
                            posPrint: controller.drawerSettings['Action']!['Share']!.value,
                          ),
                          printCompanyInfo: settings.PrintCompanyInfo(
                            companyName: controller.drawerSettings['Print Company Info']!['Company Name']!.value,
                            mobilenumber: controller.drawerSettings['Print Company Info']!['Mobile number']!.value,
                            address: controller.drawerSettings['Print Company Info']!['Email']!.value,
                            email: controller.drawerSettings['Print Company Info']!['Address']!.value,
                          ),
                          printTaxes: settings.PrintTaxes(
                            totalItemQuantity: controller.drawerSettings['Print Taxes']!['Total Item Quantity']!.value,
                            vatgst: controller.drawerSettings['Print Taxes']!['VAT/GST']!.value,
                          ));
                      print(jsonEncode(data.toJson()));
                      Get.close(1);
                    },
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
                          //Print Company Info
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Print Company Info',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller.drawerSettings['Print Company Info']!
                                    .entries.length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings['Print Company Info']!
                                      .keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings['Print Company Info']!
                                      .values
                                      .toList()[index],
                                  onChanged: (value) {
                                    controller
                                        .drawerSettings['Print Company Info']!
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

                          //Print Taxes
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Print Taxes',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller.drawerSettings['Print Taxes']!
                                    .entries.length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings['Print Taxes']!.keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings['Print Taxes']!.values
                                      .toList()[index],
                                  onChanged: (value) {
                                    controller
                                        .drawerSettings['Print Taxes']!.values
                                        .toList()[index]
                                        .value = value;
                                    controller.update();
                                  },
                                ),
                              ),
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Action
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Actions',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...List.generate(
                                controller
                                    .drawerSettings['Action']!.entries.length,
                                (index) => BuildToggleRow(
                                  title: controller
                                      .drawerSettings['Action']!.keys
                                      .toList()[index],
                                  value: controller
                                      .drawerSettings['Action']!.values
                                      .toList()[index],
                                  onChanged: (value) {
                                    controller.drawerSettings['Action']!.values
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
