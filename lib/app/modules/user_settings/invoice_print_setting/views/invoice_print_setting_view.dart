import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';

import '../controllers/invoice_print_setting_controller.dart';
import '../widget/invoice_print_drawer_settings.dart';

class InvoicePrintSettingView extends GetView<InvoicePrintSettingController> {
  const InvoicePrintSettingView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<InvoicePrintSettingController>(
      init: InvoicePrintSettingController(),
      builder: (controller) => Scaffold(
        key: controller.scaffoldKey,
        appBar: AppBar(
          title: Text('Preview'),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(MdiIcons.storefrontOutline),
            ),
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

        endDrawer: InvoicePrintDrawerSettings(),

        //Action Button
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(color: AcnooAppColors.kWhite),
          child: Row(
            children: [
              Visibility(
                visible: controller.drawerSettings['Action']!['Print']!.value,
                child: Expanded(
                  child: InkWell(
                    //TODO:Add Print Action
                    onTap: () => print('Print'),
                    child: Container(
                      height: 87.h,
                      alignment: Alignment.center,
                      color: AcnooAppColors.kbg,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/acnoo_assets/printer_icon.png',
                            height: 32.h,
                            width: 32.h,
                            color: AcnooAppColors.kPrimary,
                          ),
                          RSizedBox.vertical(5),
                          Text(
                            'Print',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16.spMax,
                              color: AcnooAppColors.kPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Visibility(
                visible:
                    controller.drawerSettings['Action']!['Pos Print']!.value,
                child: Expanded(
                  child: Container(
                    height: 87.h,
                    color: Color(0xffF5EAFF),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/acnoo_assets/pos_icon.png',
                          height: 32.h,
                          width: 32.h,
                        ),
                        RSizedBox.vertical(5),
                        Text(
                          'POS Print',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            color: Color(0xff9D31FF),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Visibility(
                visible: controller.drawerSettings['Action']!['Share']!.value,
                child: Expanded(
                  child: Container(
                    height: 87.h,
                    color: AcnooAppColors.k05.withOpacity(0.15),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          MdiIcons.share,
                          color: AcnooAppColors.k05,
                          size: 32.spMax,
                        ),
                        RSizedBox.vertical(5),
                        Text(
                          'Share',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            color: AcnooAppColors.k05,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),

        body: AcnooScaffoldContainer(
          child: SingleChildScrollView(
            padding: REdgeInsets.fromLTRB(16, 20, 16, 16),
            child: Column(
              children: [
                //Heading
                Align(
                  alignment: Alignment.topCenter,
                  child: Column(
                    children: [
                      //Company Name
                      Visibility(
                        visible: controller
                            .drawerSettings['Print Company Info']![
                                'Company Name ']!
                            .value,
                        child: Text(
                          'Maan Technology',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16.spMax,
                            fontWeight: FontWeight.w500,
                          ),
                        ).marginOnly(bottom: 4.h),
                      ),

                      //Mobile Number
                      Visibility(
                        visible: controller
                            .drawerSettings['Print Company Info']![
                                'Mobile number']!
                            .value,
                        child: Text(
                          'Mobile: 01991122666',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 12.spMax,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                        ).marginOnly(bottom: 4.h),
                      ),

                      //Address
                      Visibility(
                        visible: controller
                            .drawerSettings['Print Company Info']!['Address']!
                            .value,
                        child: Text(
                          'RH Home Cener, 2nd floor',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 12.spMax,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                //Divider
                Container(
                  height: 1,
                  width: ScreenUtil().screenWidth,
                  margin: REdgeInsets.symmetric(vertical: 18),
                  color: AcnooAppColors.kLine,
                ),

                //Customer Overview
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Name: sahidul islam',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      'Inv# 15462',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                RSizedBox.vertical(4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Mobile: 01991122666',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12.spMax,
                      ),
                    ),
                    Text(
                      'Nov 2, 2022',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12.spMax,
                      ),
                    ),
                  ],
                ),
                RSizedBox.vertical(4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Payment : Cash',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12.spMax,
                      ),
                    ),
                    Text(
                      'Time: 20:30',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12.spMax,
                      ),
                    ),
                  ],
                ),
                RSizedBox.vertical(30),

                //Item Overview
                CustomTable(
                  productName: 'Pen',
                  quantity: 20,
                  unitPrice: 500,
                ),

                //Divider
                Container(
                  height: 1,
                  width: ScreenUtil().screenWidth,
                  margin: REdgeInsets.symmetric(vertical: 18),
                  color: AcnooAppColors.kLine,
                ),

                //Sub Total Amount
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    //Titles
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Sub Total',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),
                        Text(
                          'Discount 30%',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),
                        Visibility(
                          visible: controller
                              .drawerSettings['Print Taxes']!['VAT/GST']!.value,
                          child: Text(
                            'Total Vat',
                            style: AcnooTextStyle.kSubtitleText
                                .copyWith(fontSize: 12.spMax),
                          ).marginOnly(bottom: 4.h),
                        ),
                        Text(
                          'Delivery Charge',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ),
                      ],
                    ),
                    RSizedBox.horizontal(48),
                    //Values
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '\$3000.00',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),
                        Text(
                          '\$500.00',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),
                        Text(
                          '\$100.00',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),
                        Text(
                          '\$400.00',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ),
                      ],
                    )
                  ],
                ),
                //Divider
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    height: 1,
                    width: ScreenUtil().screenWidth / 1.5,
                    margin: REdgeInsets.symmetric(vertical: 8),
                    color: AcnooAppColors.kLine,
                  ),
                ),

                // Total Payable
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    //Titles
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Total Payable',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 12.spMax,
                            fontWeight: FontWeight.w500,
                          ),
                        ).marginOnly(bottom: 4.h),
                        Text(
                          'Paid',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),
                        Text(
                          'Due',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),
                      ],
                    ),
                    RSizedBox.horizontal(48),
                    //Values
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '\$3000.00',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 12.spMax,
                            fontWeight: FontWeight.w500,
                          ),
                        ).marginOnly(bottom: 4.h),
                        Text(
                          '\$500.00',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),
                        Text(
                          '\$100.00',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),
                      ],
                    )
                  ],
                ),

                //Divider
                Container(
                  height: 1,
                  width: ScreenUtil().screenWidth,
                  margin: REdgeInsets.symmetric(vertical: 30),
                  color: AcnooAppColors.kLine,
                ),
                Text(
                  'Thank you for your purchase',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 12.spMax,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomTable extends StatelessWidget {
  const CustomTable({
    Key? key,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    this.itemCount = 5,
  }) : super(key: key);
  final String productName;
  final int quantity;
  final double unitPrice;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        //Serial No
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Title
            Text(
              'SL',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12.spMax,
                fontWeight: FontWeight.w600,
              ),
            ),
            RSizedBox.vertical(8),

            ...List.generate(
              itemCount,
              (index) => Text(
                "${index + 1}",
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 12.spMax,
                ),
              ),
            )
          ],
        ),

        //Product Name
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Title
            Text(
              'Product Name',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12.spMax,
                fontWeight: FontWeight.w600,
              ),
            ),
            RSizedBox.vertical(8),

            ...List.generate(
              itemCount,
              (index) => Text(
                productName,
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 12.spMax,
                ),
              ),
            )
          ],
        ),

        //Quantity
        Column(
          children: [
            //Title
            Text(
              'QTY',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12.spMax,
                fontWeight: FontWeight.w600,
              ),
            ),
            RSizedBox.vertical(8),
            ...List.generate(
              itemCount,
              (index) => Text(
                "$quantity",
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 12.spMax,
                ),
              ),
            )
          ],
        ),

        //Unit Price
        Column(
          children: [
            //Title
            Text(
              'U. PRICE',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12.spMax,
                fontWeight: FontWeight.w600,
              ),
            ),
            RSizedBox.vertical(8),

            ...List.generate(
              itemCount,
              (index) => Text(
                '\$${unitPrice}',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 12.spMax,
                  color: AcnooAppColors.kParagraphColor,
                ),
              ),
            )
          ],
        ),

        //Total Price
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            //Title
            Text(
              'TOTAL',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontSize: 12.spMax,
                fontWeight: FontWeight.w600,
              ),
            ),

            RSizedBox.vertical(8),

            ...List.generate(
              itemCount,
              (index) => Text(
                '\$${(unitPrice * quantity).toStringAsFixed(2)}',
                style: AcnooTextStyle.kSubtitleText.copyWith(
                  fontSize: 12.spMax,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
          ],
        ),
      ],
    );
  }
}
