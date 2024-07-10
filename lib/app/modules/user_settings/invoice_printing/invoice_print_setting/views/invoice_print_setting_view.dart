import 'package:flutter/material.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../core/helpers/extensions.dart';
import '../../../../../../core/invoice_model_handler/invoice_model_handler.dart'
    as imh;
import '../../../../../../services/printing_templates/thermal_printing_samples.dart';
import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/user_info/user_info_model.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../../../../../widgets/generate_pdf.dart';
import '../../../../home/modules/user_settings/controllers/user_settings_controller.dart';
import '../controllers/invoice_print_setting_controller.dart';
import '../widget/invoice_print_drawer_settings.dart';

import 'thermal_print/custom_invoice_table.dart';

part 'a4_print/a4_invoice.dart';
part 'a4_print/a4_invoice_items_table.dart';
part 'invoice_type_widget.dart';
part 'thermal_print/thermal_invoice.dart';

class InvoicePrintSettingView extends StatelessWidget {
  const InvoicePrintSettingView({super.key});
  @override
  Widget build(BuildContext context) {
    final _forcePdf = (Get.arguments?['force_pdf'] as bool?) ?? false;

    return GetBuilder<InvoicePrintSettingController>(
      init: InvoicePrintSettingController(),
      builder: (controller) => Scaffold(
        key: controller.scaffoldKey,
        appBar: AppBar(
          title: Text(
            controller.fromTransaction
                ? _forcePdf
                    ? LangKeys.pdfPreview.tr // PDF Preview
                    : LangKeys.invoice.tr //'Invoice'
                : LangKeys.preview.tr, //'Preview',
          ),
          actions: [
            /* Visibility(
              visible: !controller.fromTransaction,
              child: IconButton(
                onPressed: () {},
                icon: Icon(MdiIcons.storefrontOutline),
              ),
             ), */
            Visibility(
              visible: !controller.fromTransaction,
              child: IconButton(
                onPressed: () async => await Get.to(
                  () => InvoicePrintSettingsPage(controller: controller),
                )?.then((_) => controller.update()),
                // controller.scaffoldKey.currentState?.openEndDrawer(),
                icon: Icon(IconlyLight.setting, size: 24),
              ),
            ),
          ],
        ),

        /*
        endDrawer: (controller.fromTransaction)
            ? null
            : InvoicePrintDrawerSettings(controller: controller),
        onEndDrawerChanged: (controller.fromTransaction)
            ? null
            : (isOpened) => controller.handleSavingSettings(
                  isOpened: isOpened,
                  onError: (error) => showScaffoldToast(
                    context: context,
                    message: error,
                  ),
                ),
        */

        //Action Button
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(color: AcnooAppColors.kWhite),
          child: Row(
            children: [
              Visibility(
                visible: controller.drawerSettings['action']?['print'],
                child: Expanded(
                  child: InkWell(
                    onTap: () {
                      controller.getPDF();
                      // Get.toNamed(
                      //   '/print-invoice',
                      //   arguments: {
                      //     'print-type': 'A4',
                      //     'controller': controller,
                      //   },
                      // );
                    },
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
                            // 'Print',
                            LangKeys.print.tr,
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
                visible: controller.drawerSettings['action']?['pos_print'],
                child: Expanded(
                  child: InkWell(
                    // onTap: () => Get.toNamed(
                    //   '/print-invoice',
                    //   arguments: {
                    //     'print-type': 'Thermal',
                    //     'controller': controller,
                    //   },
                    // ),
                    onTap: () async {
                      var isConnected =
                          Get.find<UserSettingsController>().isConnected.value;
                      if (!isConnected) {
                        showScaffoldToast(
                          context: context,
                          message: LangKeys.printerNotConnected.tr,
                        );
                        Get.find<UserSettingsController>()
                            .requestBluetoothPermissions();
                        return;
                      } else {
                        // try{
                        //   print("Printing");
                        //   List<int> bytes = await ThermalPrintingSamples().getTicket(settingsModel: controller.businessSettings.invoicePrintSettingsModel(), invoiceModel: controller.getInvoiceData(),);
                        //   await PrintBluetoothThermal.writeBytes(bytes);
                        // } catch (e) {
                        //   print(e);
                        // }
                        ThermalPrintingSamples().sample(
                          Get.find<UserSettingsController>().bluetoothPrinter,
                          settingsModel: controller.businessSettings
                              .invoicePrintSettingsModel(),
                          invoiceModel: controller.getInvoiceData(),
                          userInfo: controller.userInfo ?? UserInfo(),
                        );
                      }
                    },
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
                            LangKeys.posPrint.tr,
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
              ),
              Visibility(
                visible: controller.drawerSettings['action']?['share'],
                child: Expanded(
                  child: InkWell(
                    onTap: () async {
                      if (controller.pdfPath == null) {
                        return showScaffoldToast(
                          context: context,
                          message: LangKeys.invalidInvoiceData.tr,
                        );
                      }

                      await Share.shareXFiles(
                        [XFile(controller.pdfPath!)],
                        text: LangKeys.invoice.tr,
                      );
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
                            // 'Share',
                            LangKeys.share.tr,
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
          child: controller.isLoading.value
              ? SizedBox.shrink()
              : _forcePdf
                  ? _getA4Preview(controller, !controller.fromTransaction)
                  : switch (controller.defaultPreview) {
                      "A4" =>
                        _getA4Preview(controller, !controller.fromTransaction),
                      "THERMAL" =>
                        AcnooThermalPrintPreview(controller: controller),
                      _ => AcnooThermalPrintPreview(controller: controller),
                    },
        ),
      ),
    );
  }

  Widget _getA4Preview(
    InvoicePrintSettingController controller,
    bool isPreview,
  ) {
    if (isPreview) return AcnooA4PrintPreview(controller: controller);

    if (!isPreview) {
      return PDFView(
        filePath: controller.pdfPath,
        swipeHorizontal: true,
        autoSpacing: false,
        pageFling: false,
      );
    }

    return SizedBox.shrink();
  }
}
