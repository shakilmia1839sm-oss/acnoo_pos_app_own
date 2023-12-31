import 'package:electronics_pos/app/widgets/generate_pdf.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import 'package:electronics_pos/app/widgets/common_widgets.dart';
import 'package:electronics_pos/app/widgets/constants.dart';
import 'package:share_plus/share_plus.dart';

import '../controllers/invoice_print_setting_controller.dart';
import '../widget/invoice_print_drawer_settings.dart';

class InvoicePrintSettingView extends StatelessWidget {
  const InvoicePrintSettingView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<InvoicePrintSettingController>(
      init: InvoicePrintSettingController(),
      builder: (controller) => Scaffold(
        onEndDrawerChanged: (open) {
          if (!open) {
            controller.saveSettings();
          }
        },
        key: controller.scaffoldKey,
        appBar: AppBar(
          title: Text(controller.fromTransaction ? 'Invoice' : 'Preview'),
          actions: [
            Visibility(
              visible: !controller.fromTransaction,
              child: IconButton(
                onPressed: () {},
                icon: Icon(MdiIcons.storefrontOutline),
              ),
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

        endDrawer: InvoicePrintDrawerSettings(controller: controller),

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
                  child: InkWell(
                    onTap: () async {
                      var purchase = controller.isPurchase();
                      if (purchase) {
                        var paths = await generatePurchaseDocument(
                          saleInvoice: controller.purchaseInvoice!,
                          userInfo: controller.userInfo!,
                          settings: controller.invoiceSettings,
                        );
                        final result = await Share.shareXFiles([XFile(paths)],
                            text: 'Invoice');

                        if (result.status == ShareResultStatus.success) {
                          print('Thank you for sharing the picture!');
                        }
                        print(paths);
                      } else {
                        var paths = await generateSaleDocument(
                          saleInvoice: controller.saleInvoice!,
                          userInfo: controller.userInfo!,
                          settings: controller.invoiceSettings,
                        );
                        final result = await Share.shareXFiles([XFile(paths)],
                            text: 'Invoice');

                        if (result.status == ShareResultStatus.success) {
                          print('Thank you for sharing the picture!');
                        }
                        print(paths);
                      }
                    },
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
                                'Company Name']!
                            .value,
                        child: Text(
                          controller.userInfo?.business?.name ??
                              'Business Name',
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
                          'Mobile: ${controller.userInfo?.phone ?? '12345678'}',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 12.spMax,
                            color: AcnooAppColors.kParagraphColor,
                          ),
                        ).marginOnly(bottom: 4.h),
                      ),

                      //Address
                      Visibility(
                        visible: controller
                                .drawerSettings['Print Company Info']![
                                    'Address']!
                                .value &&
                            controller.userInfo?.business?.businessAddress !=
                                null,
                        child: Text(
                          controller.saleInvoice == null &&
                                  controller.purchaseInvoice == null
                              ? 'Business Address'
                              : (controller
                                      .userInfo?.business?.businessAddress ??
                                  ""),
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
                      'Name: ${controller.saleInvoice?.party?.name ?? controller.purchaseInvoice?.party?.name ?? 'John Doe'}',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 14.spMax,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "#${controller.saleInvoice?.invoice ?? controller.purchaseInvoice?.invoice ?? '01INV20'}",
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
                      'Mobile: ${controller.saleInvoice?.party?.phone ?? controller.purchaseInvoice?.party?.phone ?? '+1 212 5462 1826'}',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12.spMax,
                      ),
                    ),
                    Text(
                      DateFormat('dd MMM yyyy').format(
                        controller.purchaseInvoice?.purchaseDate ??
                            DateTime.tryParse(
                                controller.saleInvoice?.saleDate ??
                                    '20230110 242000')!,
                      ),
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
                      'Payment : ${switch (controller.saleInvoice?.paymentTypeId ?? controller.purchaseInvoice?.paymentTypeId) {
                        1 => "Cash",
                        2 => "Bank",
                        3 => "Cheque",
                        4 => "Mobile Banking",
                        5 => "Loan",
                        _ => "Cash"
                      }}',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12.spMax,
                      ),
                    ),
                    Text(
                      'Time: ${DateFormat('hh:mm a').format(controller.purchaseInvoice?.purchaseDate ?? DateTime.tryParse(controller.saleInvoice?.saleDate ?? '20230110 242000')!)}',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12.spMax,
                      ),
                    ),
                  ],
                ),
                RSizedBox.vertical(30),

                //Item Overview
                CustomTable(
                  productNames: controller.saleInvoice?.saleDetails
                          ?.map((sale) => sale.product?.name)
                          .toList() ??
                      controller.purchaseInvoice?.purchaseDetails
                          ?.map((purchase) => purchase.product?.name)
                          .toList(),
                  quantities: controller.saleInvoice?.saleDetails
                          ?.map((sale) => sale.quantity ?? 0)
                          .toList() ??
                      controller.purchaseInvoice?.purchaseDetails
                          ?.map((purchase) => purchase.quantity ?? 0)
                          .toList(),
                  unitPrices: controller.saleInvoice?.saleDetails
                          ?.map((sale) => sale.salePrice ?? 0)
                          .toList() ??
                      controller.purchaseInvoice?.purchaseDetails
                          ?.map((purchase) => purchase.purchasePrice ?? 0)
                          .toList(),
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
                          'Discount ${controller.saleInvoice?.discountPercent ?? controller.purchaseInvoice?.discountPercent ?? 0}%',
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
                        //Subtotal Amount
                        Text(
                          '\$${(controller.saleInvoice?.totalAmount ?? controller.purchaseInvoice?.totalAmount)?.toStringAsFixed(2) ?? 0}',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),
                        Text(
                          '\$${controller.saleInvoice?.discount ?? controller.purchaseInvoice?.discount ?? 0}',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),
                        Text(
                          '\$${controller.saleInvoice?.vatAmount ?? controller.purchaseInvoice?.vatAmount ?? 0}',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),

                        //Delivery Charge
                        Text(
                          '\$${0}',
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
                        //Total Payble Amount
                        Text(
                          '\$${(controller.saleInvoice?.grandTotal ?? controller.purchaseInvoice?.totalAmount)?.toStringAsFixed(2) ?? 0}',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 12.spMax,
                            fontWeight: FontWeight.w500,
                          ),
                        ).marginOnly(bottom: 4.h),

                        //Paid Amount
                        Text(
                          '\$${(controller.saleInvoice?.paidAmount ?? controller.purchaseInvoice?.paidAmount)?.toStringAsFixed(2) ?? 0}',
                          style: AcnooTextStyle.kSubtitleText
                              .copyWith(fontSize: 12.spMax),
                        ).marginOnly(bottom: 4.h),

                        //Due Amount
                        Text(
                          '\$${(controller.saleInvoice?.dueAmount ?? controller.purchaseInvoice?.dueAmount)?.toStringAsFixed(2) ?? 0}',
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

                //Thank you message
                Text(
                  'Thank you for your purchase',
                  style: AcnooTextStyle.kSubtitleText.copyWith(
                    fontSize: 12.spMax,
                  ),
                ),
                const Gap(10),
                Text(
                  'Powered By: Acnoo.com',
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
    super.key,
    this.productNames,
    this.quantities,
    this.unitPrices,
  });
  final List<String?>? productNames;
  final List<num>? quantities;
  final List<num>? unitPrices;

  @override
  Widget build(BuildContext context) {
    int itemCount = productNames?.length ?? 2;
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
                productNames?[index] ?? "Pen",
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
                "${quantities?[index] ?? '0'}",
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
                '\$${unitPrices?[index].toStringAsFixed(2) ?? "0"}',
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
                '\$${((unitPrices?[index] ?? 0) * (quantities?[index] ?? 0)).toStringAsFixed(2)}',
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
