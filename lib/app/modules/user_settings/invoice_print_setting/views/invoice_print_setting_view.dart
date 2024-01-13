import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../widgets/common_widgets.dart';
import '../../../../widgets/constants.dart';
import '../../../../../core/helpers/extensions.dart';
import '../../../../widgets/generate_pdf.dart';
import '../controllers/invoice_print_setting_controller.dart';
import '../widget/custom_invoice_table.dart';
import '../widget/invoice_print_drawer_settings.dart';

part 'company_header.dart';
part 'customer_overview.dart';
part 'invoice_type_widget.dart';

class InvoicePrintSettingView extends StatelessWidget {
  const InvoicePrintSettingView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<InvoicePrintSettingController>(
      init: InvoicePrintSettingController(),
      builder: (controller) => Scaffold(
        onEndDrawerChanged: (open) => !open ? controller.saveSettings() : null,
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
                size: 24,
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
                      height: 87,
                      alignment: Alignment.center,
                      color: AcnooAppColors.kbg,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/acnoo_assets/printer_icon.png',
                            height: 32,
                            width: 32,
                            color: AcnooAppColors.kPrimary,
                          ),
                          Gap(5),
                          Text(
                            'Print',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16,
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
                    height: 87,
                    color: Color(0xffF5EAFF),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/acnoo_assets/pos_icon.png',
                          height: 32,
                          width: 32,
                        ),
                        const Gap(5),
                        Text(
                          'POS Print',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontSize: 16,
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
                      height: 87,
                      color: AcnooAppColors.k05.withOpacity(0.15),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            MdiIcons.share,
                            color: AcnooAppColors.k05,
                            size: 32,
                          ),
                          const Gap(5),
                          Text(
                            'Share',
                            style: AcnooTextStyle.kSubtitleText.copyWith(
                              fontSize: 16,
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
            padding: EdgeInsets.fromLTRB(16, 20, 16, 16),
            child: Column(
              children: [
                //Heading
                _CompanyHeader(
                  controller: controller,
                  companyName: controller.userInfo?.business?.name ?? '',
                  companyPhoneNumber: controller.userInfo?.phone ?? '',
                  companyAddress:
                      controller.userInfo?.business?.businessAddress ?? "",
                  companyEmailAddress: controller.userInfo?.email ?? '',
                ),

                // Customer Overview
                _PartyOverview(
                  controller: controller,
                  partyName: controller.saleInvoice?.party?.name ??
                      controller.purchaseInvoice?.party?.name ??
                      (controller.dueInvoice?.purchase?.party?.name ??
                          controller.dueInvoice?.sale?.party?.name),
                  partyPhoneNumber: controller.saleInvoice?.party?.phone ??
                      controller.purchaseInvoice?.party?.phone ??
                      (controller.dueInvoice?.purchase?.party?.phone ??
                          controller.dueInvoice?.sale?.party?.phone),
                  invoiceNumber: controller.saleInvoice?.invoice ??
                      controller.purchaseInvoice?.invoice ??
                      controller.dueInvoice?.invoice,
                  invoiceDate: controller.purchaseInvoice?.purchaseDate ??
                      DateTime.tryParse(
                        controller.saleInvoice?.saleDate ?? '20230110 242000',
                      ),
                  paymentID: controller.saleInvoice?.paymentTypeId ??
                      controller.purchaseInvoice?.paymentTypeId,
                ),
                const Gap(30),

                // Invoice Widget
                switch (controller.invoiceType) {
                  AcnooInvoiceType.DUE => _DueInvoice(
                      controller: controller,
                      descriptions: [controller.dueInvoice?.note ?? ''],
                      note: controller.dueInvoice?.note,
                      amounts: [
                        num.tryParse(controller.dueInvoice?.amount ?? '') ?? 0
                      ],
                    ),
                  AcnooInvoiceType.SALE ||
                  AcnooInvoiceType.PURCHASE =>
                    _SalePurchaseInvoice(
                      controller: controller,
                    ),
                },

                // Credit Info
                Column(
                  children: [
                    Divider(
                      color: AcnooAppColors.kLine,
                      height: 15 * 2,
                      thickness: 1,
                    ),
                    //Thank you message
                    Text(
                      'Thank you for ${switch (controller.invoiceType) {
                        AcnooInvoiceType.DUE => 'the payment',
                        _ => 'your purchase'
                      }}',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12,
                      ),
                    ),
                    const Gap(10),
                    Text(
                      'Powered By: Acnoo.com',
                      style: AcnooTextStyle.kSubtitleText.copyWith(
                        fontSize: 12,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
