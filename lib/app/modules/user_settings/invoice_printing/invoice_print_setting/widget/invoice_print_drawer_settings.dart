import 'package:flutter/material.dart';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:feather_icons/feather_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../../../services/language/lang_keys.dart';
import '../../../../../data/business/business_settings/business_settings_repo.dart';
import '../../../../../widgets/common_widgets.dart';
import '../../../../../widgets/constants.dart';
import '../controllers/invoice_print_setting_controller.dart';

part 'invoice_print_settings_page.dart';

class InvoicePrintDrawerSettings extends StatelessWidget {
  const InvoicePrintDrawerSettings({
    super.key,
    required this.controller,
  });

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
                    onTap: () =>
                        controller.scaffoldKey.currentState?.closeEndDrawer(),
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
                          //Printer Settings
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Printer Settings',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 12),
                              ...controller
                                  .drawerSettings["printer_settings"]!.entries
                                  .map((printer) {
                                if (printer.value is! Map) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: AcnooAppColors.kLine,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('Default Preview'),
                                        _defaultPreviewDropdown(
                                          controller.drawerSettings[
                                                  "printer_settings"]![
                                              "default_preview"],
                                        ),
                                      ],
                                    ),
                                  ).marginOnly(bottom: 12);
                                } else {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        color: Color(0xffDFE7FF),
                                        padding: REdgeInsets.symmetric(
                                            horizontal: 4),
                                        child: Text(
                                          controller.businessSettings.titleDict
                                                  .getSettingsTitle(
                                                ABSettingsType
                                                        .INVOICE.titlePrefix +
                                                    printer.key,
                                              ) ??
                                              'N/A',
                                          style: AcnooTextStyle.kSubtitleText
                                              .copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      Column(
                                        children: (printer.value is! Map)
                                            ? List.empty()
                                            : (printer.value
                                                    as Map<String, dynamic>)
                                                .entries
                                                .map(
                                                  (printerProps) => Container(
                                                    decoration: BoxDecoration(
                                                      border: Border(
                                                        bottom: BorderSide(
                                                          color: AcnooAppColors
                                                              .kLine,
                                                        ),
                                                      ),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        Text(
                                                          controller
                                                                  .businessSettings
                                                                  .titleDict
                                                                  .getSettingsTitle(
                                                                ABSettingsType
                                                                        .INVOICE
                                                                        .titlePrefix +
                                                                    printerProps
                                                                        .key,
                                                              ) ??
                                                              'N/A',
                                                        ),
                                                        switch (printer.key +
                                                            "_" +
                                                            printerProps.key) {
                                                          "normal_printer_paper_size" =>
                                                            _normalPrinterPaperSizeDropdown(
                                                              printerProps
                                                                  .value,
                                                            ),
                                                          "normal_printer_text_size" =>
                                                            _normalPrinterTextSizeDropdown(
                                                              printerProps
                                                                  .value,
                                                            ),
                                                          "thermal_printer_paper_size" =>
                                                            _thermalPrinterTextSizeDropdown(
                                                              printerProps
                                                                  .value,
                                                            ),
                                                          _ =>
                                                            SizedBox.shrink(),
                                                        }
                                                      ],
                                                    ),
                                                  ),
                                                )
                                                .toList(),
                                      ),
                                      RSizedBox(height: 24),
                                    ],
                                  );
                                }
                              }),
                            ],
                          ),
                          RSizedBox(height: 24),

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
                              ...controller
                                  .drawerSettings["company_info"]!.entries
                                  .map(
                                (entry) => (entry.value is bool)
                                    ? BuildToggleRow(
                                        title: controller
                                                .businessSettings.titleDict
                                                .getSettingsTitle(
                                              ABSettingsType
                                                      .INVOICE.titlePrefix +
                                                  entry.key,
                                            ) ??
                                            '',
                                        value: entry.value,
                                        onChanged: (value) {
                                          controller.drawerSettings[
                                                  "company_info"]![entry.key] =
                                              value;
                                          controller.update();
                                        },
                                      )
                                    : SizedBox.shrink(),
                              ),
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Invoice Items
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Items',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...controller
                                  .drawerSettings["invoice_item"]!.entries
                                  .map(
                                (entry) => (entry.value is bool)
                                    ? BuildToggleRow(
                                        title: controller
                                                .businessSettings.titleDict
                                                .getSettingsTitle(
                                              ABSettingsType
                                                      .INVOICE.titlePrefix +
                                                  entry.key,
                                            ) ??
                                            '',
                                        value: entry.value,
                                        onChanged: (value) {
                                          controller.drawerSettings[
                                                  "invoice_item"]![entry.key] =
                                              value;
                                          controller.update();
                                        },
                                      )
                                    : SizedBox.shrink(),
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
                              ...controller.drawerSettings["action"]!.entries
                                  .map(
                                (entry) => (entry.value is bool)
                                    ? BuildToggleRow(
                                        title: controller
                                                .businessSettings.titleDict
                                                .getSettingsTitle(
                                              ABSettingsType
                                                      .INVOICE.titlePrefix +
                                                  entry.key,
                                            ) ??
                                            '',
                                        value: entry.value,
                                        onChanged: (value) {
                                          controller.drawerSettings["action"]![
                                              entry.key] = value;
                                          controller.update();
                                        },
                                      )
                                    : SizedBox.shrink(),
                              ),
                            ],
                          ),
                          RSizedBox(height: 24),

                          //Invoice Footer
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: Color(0xffDFE7FF),
                                padding: REdgeInsets.symmetric(horizontal: 4),
                                child: Text(
                                  'Invoice Footer',
                                  style: AcnooTextStyle.kSubtitleText.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              RSizedBox(height: 4),
                              ...controller
                                  .drawerSettings["print_footer_settings"]!
                                  .entries
                                  .map(
                                (entry) => (entry.value is bool)
                                    ? Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Row(
                                            children: [
                                              Checkbox.adaptive(
                                                visualDensity: VisualDensity(
                                                    horizontal: -4,
                                                    vertical: -4),
                                                value: entry.value,
                                                onChanged: (value) {
                                                  controller.drawerSettings[
                                                          "print_footer_settings"]![
                                                      entry.key] = value;
                                                  controller.update();
                                                },
                                              ),
                                              Text(
                                                controller.businessSettings
                                                        .titleDict
                                                        .getSettingsTitle(
                                                      ABSettingsType.INVOICE
                                                              .titlePrefix +
                                                          entry.key,
                                                    ) ??
                                                    '',
                                              )
                                            ],
                                          ),
                                          Visibility(
                                            visible: (entry.key ==
                                                    'show_message_title')
                                                ? entry.value
                                                : false,
                                            child: Padding(
                                              padding: const EdgeInsets.all(8),
                                              child: TextFormField(
                                                controller:
                                                    TextEditingController(
                                                  text: controller
                                                              .drawerSettings[
                                                          "print_footer_settings"]
                                                      ?["message_title"],
                                                ),
                                                decoration: InputDecoration(
                                                  labelText: 'Enter title',
                                                ),
                                                onChanged: (value) => controller
                                                            .drawerSettings[
                                                        "print_footer_settings"]
                                                    ?["message_title"] = value,
                                              ),
                                            ),
                                          ),
                                          Visibility(
                                            visible: (entry.key ==
                                                    'show_custom_message')
                                                ? entry.value
                                                : false,
                                            child: Padding(
                                              padding: const EdgeInsets.all(8),
                                              child: TextFormField(
                                                controller:
                                                    TextEditingController(
                                                  text: controller
                                                              .drawerSettings[
                                                          "print_footer_settings"]
                                                      ?["message_body"],
                                                ),
                                                decoration: InputDecoration(
                                                  labelText: 'Enter message',
                                                ),
                                                onChanged: (value) => controller
                                                            .drawerSettings[
                                                        "print_footer_settings"]
                                                    ?["message_body"] = value,
                                              ),
                                            ),
                                          ),
                                        ],
                                      )
                                    : SizedBox.shrink(),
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

            SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ],
        ),
      ),
    );
  }

  Widget _defaultPreviewDropdown(String? selectedValue) {
    return DropdownButton2(
      style: AcnooDropdownStyle.textStyle,
      iconStyleData: AcnooDropdownStyle.iconStyle,
      dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
      menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
      underline: SizedBox.shrink(),
      items: [
        "A4",
        "Thermal",
      ]
          .map(
            (preview) => DropdownMenuItem(
              child: Text(preview),
              value: preview.toUpperCase(),
            ),
          )
          .toList(),
      value: selectedValue,
      onChanged: (newValue) {
        controller.drawerSettings['printer_settings']?['default_preview'] =
            newValue;
        controller.update();
      },
    );
  }

  Widget _normalPrinterPaperSizeDropdown(String? selectedValue) {
    return DropdownButton2(
      style: AcnooDropdownStyle.textStyle,
      iconStyleData: AcnooDropdownStyle.iconStyle,
      dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
      menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
      underline: SizedBox.shrink(),
      items: controller.normalPrinterPaperSize
          .map(
            (paperSize) => DropdownMenuItem(
              child: Text(paperSize),
              value: paperSize.toUpperCase(),
            ),
          )
          .toList(),
      value: selectedValue,
      onChanged: (newValue) {
        controller.drawerSettings["printer_settings"]?["normal_printer"]
            ?["paper_size"] = newValue;

        controller.update();
      },
    );
  }

  Widget _normalPrinterTextSizeDropdown(String? selectedValue) {
    return DropdownButton2(
      style: AcnooDropdownStyle.textStyle,
      iconStyleData: AcnooDropdownStyle.iconStyle,
      dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
      menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
      underline: SizedBox.shrink(),
      items: controller.normalPrinterTextSize
          .map(
            (paperSize) => DropdownMenuItem(
              child: Text(paperSize),
              value: paperSize.toUpperCase(),
            ),
          )
          .toList(),
      value: selectedValue,
      onChanged: (newValue) {
        controller.drawerSettings["printer_settings"]?["normal_printer"]
            ?["text_size"] = newValue;
        controller.update();
      },
    );
  }

  Widget _thermalPrinterTextSizeDropdown(String? selectedValue) {
    return DropdownButton2(
      style: AcnooDropdownStyle.textStyle,
      iconStyleData: AcnooDropdownStyle.iconStyle,
      dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
      menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
      underline: SizedBox.shrink(),
      items: controller.thermalPrinterPaperSize
          .map(
            (paperSize) => DropdownMenuItem(
              child: Text(paperSize),
              value: paperSize.toUpperCase(),
            ),
          )
          .toList(),
      value: selectedValue,
      onChanged: (newValue) {
        controller.drawerSettings["printer_settings"]?["thermal_printer"]
            ?["paper_size"] = newValue;
        controller.update();
      },
    );
  }
}
