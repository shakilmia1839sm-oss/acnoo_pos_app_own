part of 'invoice_print_drawer_settings.dart';

class InvoicePrintSettingsPage extends StatelessWidget {
  const InvoicePrintSettingsPage({
    super.key,
    required this.controller,
  });
  final InvoicePrintSettingController controller;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        controller.handleSavingSettings(isOpened: false);
        return true;
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          // final _size = constraints.biggest;
          return Scaffold(
            appBar: AppBar(title: const Text('Invoice Print')),
            body: DefaultTabController(
              length: 2,
              child: AcnooScaffoldContainer(
                topBar: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AcnooAppColors.kbg2,
                    border: Border(
                      bottom: BorderSide(
                        color: AcnooAppColors.kLine,
                      ),
                    ),
                  ),
                  child: TabBar(
                    tabs: [
                      "Regular",
                      "Thermal",
                    ].map((_tab) => Tab(child: Text(_tab))).toList(),
                    labelColor: AcnooAppColors.kPrimary,
                    indicator: BoxDecoration(
                      color: AcnooAppColors.kPrimary.withOpacity(0.05),
                      border: Border(
                        bottom: BorderSide(
                          color: AcnooAppColors.kPrimary,
                          width: 1.2,
                        ),
                      ),
                    ),
                    unselectedLabelColor: AcnooAppColors.kParagraphColor,
                  ),
                ),
                child: TabBarView(
                  children: [
                    _RegularPrinterTab(controller: controller),
                    _ThermalPrinterTab(controller: controller),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RegularPrinterTab extends StatefulWidget {
  const _RegularPrinterTab({super.key, required this.controller});
  final InvoicePrintSettingController controller;

  @override
  State<_RegularPrinterTab> createState() => _RegularPrinterTabState();
}

class _RegularPrinterTabState extends State<_RegularPrinterTab> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: REdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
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

          ...widget.controller.drawerSettings["printer_settings"]!.entries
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Default Preview'),
                    _defaultPreviewDropdown(
                      widget.controller.drawerSettings["printer_settings"]![
                          "default_preview"],
                    ),
                  ],
                ),
              ).marginOnly(bottom: 12);
            } else {
              return switch (printer.key) {
                "thermal_printer" => SizedBox.shrink(),
                _ => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        color: Color(0xffDFE7FF),
                        padding: REdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          widget.controller.businessSettings.titleDict
                                  .getSettingsTitle(
                                ABSettingsType.INVOICE.titlePrefix +
                                    printer.key,
                              ) ??
                              'N/A',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ),

                      // Printer Settings
                      Column(
                        children: (printer.value is! Map)
                            ? List.empty()
                            : (printer.value as Map<String, dynamic>)
                                .entries
                                .map(
                                  (printerProps) => Container(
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
                                        Text(
                                          widget.controller.businessSettings
                                                  .titleDict
                                                  .getSettingsTitle(
                                                ABSettingsType
                                                        .INVOICE.titlePrefix +
                                                    printerProps.key,
                                              ) ??
                                              'N/A',
                                        ),
                                        switch (printer.key +
                                            "_" +
                                            printerProps.key) {
                                          "normal_printer_paper_size" =>
                                            _normalPrinterPaperSizeDropdown(
                                              printerProps.value,
                                            ),
                                          "normal_printer_text_size" =>
                                            _normalPrinterTextSizeDropdown(
                                              printerProps.value,
                                            ),
                                          _ => SizedBox.shrink(),
                                        }
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                      const RSizedBox(height: 24),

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
                          const RSizedBox(height: 4),
                          ...widget.controller.drawerSettings["company_info"]!
                              .entries
                              .map(
                            (entry) => (entry.value is bool)
                                ? BuildToggleRow(
                                    title: widget.controller.businessSettings
                                            .titleDict
                                            .getSettingsTitle(
                                          ABSettingsType.INVOICE.titlePrefix +
                                              entry.key,
                                        ) ??
                                        '',
                                    value: entry.value,
                                    onChanged: (value) => setState(() {
                                      widget.controller.drawerSettings[
                                          "company_info"]![entry.key] = value;
                                      widget.controller.update();
                                    }),
                                  )
                                : SizedBox.shrink(),
                          ),
                        ],
                      ),
                      const RSizedBox(height: 24),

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
                          const RSizedBox(height: 4),
                          ...widget.controller.drawerSettings["invoice_item"]!
                              .entries
                              .map(
                            (entry) => (entry.value is bool)
                                ? BuildToggleRow(
                                    title: widget.controller.businessSettings
                                            .titleDict
                                            .getSettingsTitle(
                                          ABSettingsType.INVOICE.titlePrefix +
                                              entry.key,
                                        ) ??
                                        '',
                                    value: entry.value,
                                    onChanged: (value) => setState(() {
                                      widget.controller.drawerSettings[
                                          "invoice_item"]![entry.key] = value;
                                      widget.controller.update();
                                    }),
                                  )
                                : SizedBox.shrink(),
                          ),
                        ],
                      ),
                      const RSizedBox(height: 24),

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
                          ...widget.controller.drawerSettings["action"]!.entries
                              .map(
                            (entry) => (entry.value is bool)
                                ? BuildToggleRow(
                                    title: widget.controller.businessSettings
                                            .titleDict
                                            .getSettingsTitle(
                                          ABSettingsType.INVOICE.titlePrefix +
                                              entry.key,
                                        ) ??
                                        '',
                                    value: entry.value,
                                    onChanged: (value) {
                                      widget.controller.drawerSettings[
                                          "action"]![entry.key] = value;
                                      widget.controller.update();
                                    },
                                  )
                                : SizedBox.shrink(),
                          ),
                        ],
                      ),
                      const RSizedBox(height: 24),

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
                          ...widget.controller
                              .drawerSettings["print_footer_settings"]!.entries
                              .map(
                            (entry) => (entry.value is bool)
                                ? Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(
                                        children: [
                                          Checkbox.adaptive(
                                            visualDensity: VisualDensity(
                                                horizontal: -4, vertical: -4),
                                            value: entry.value,
                                            onChanged: (value) => setState(() {
                                              widget.controller.drawerSettings[
                                                      "print_footer_settings"]![
                                                  entry.key] = value;
                                              widget.controller.update();
                                            }),
                                          ),
                                          Text(
                                            widget.controller.businessSettings
                                                    .titleDict
                                                    .getSettingsTitle(
                                                  ABSettingsType
                                                          .INVOICE.titlePrefix +
                                                      entry.key,
                                                ) ??
                                                '',
                                          )
                                        ],
                                      ),
                                      Visibility(
                                        visible:
                                            (entry.key == 'show_message_title')
                                                ? entry.value
                                                : false,
                                        child: Padding(
                                          padding: const EdgeInsets.all(8),
                                          child: TextFormField(
                                            controller: TextEditingController(
                                              text: widget.controller
                                                          .drawerSettings[
                                                      "print_footer_settings"]
                                                  ?["message_title"],
                                            ),
                                            decoration: InputDecoration(
                                              labelText: 'Enter title',
                                            ),
                                            onChanged: (value) =>
                                                widget.controller
                                                            .drawerSettings[
                                                        "print_footer_settings"]
                                                    ?["message_title"] = value,
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                        visible:
                                            (entry.key == 'show_custom_message')
                                                ? entry.value
                                                : false,
                                        child: Padding(
                                          padding: const EdgeInsets.all(8),
                                          child: TextFormField(
                                            controller: TextEditingController(
                                              text: widget.controller
                                                          .drawerSettings[
                                                      "print_footer_settings"]
                                                  ?["message_body"],
                                            ),
                                            decoration: InputDecoration(
                                              labelText: 'Enter message',
                                            ),
                                            onChanged: (value) =>
                                                widget.controller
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
                      const RSizedBox(height: 24),
                    ],
                  ),
              };
            }
          }),
        ],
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
      onChanged: (newValue) => setState(() {
        widget.controller.drawerSettings['printer_settings']
            ?['default_preview'] = newValue;
        widget.controller.update();
      }),
    );
  }

  Widget _normalPrinterPaperSizeDropdown(String? selectedValue) {
    return DropdownButton2(
      style: AcnooDropdownStyle.textStyle,
      iconStyleData: AcnooDropdownStyle.iconStyle,
      dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
      menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
      underline: SizedBox.shrink(),
      items: widget.controller.normalPrinterPaperSize
          .map(
            (paperSize) => DropdownMenuItem(
              child: Text(paperSize),
              value: paperSize.toUpperCase(),
            ),
          )
          .toList(),
      value: selectedValue,
      onChanged: (newValue) => setState(() {
        widget.controller.drawerSettings["printer_settings"]?["normal_printer"]
            ?["paper_size"] = newValue;

        widget.controller.update();
      }),
    );
  }

  Widget _normalPrinterTextSizeDropdown(String? selectedValue) {
    return DropdownButton2(
      style: AcnooDropdownStyle.textStyle,
      iconStyleData: AcnooDropdownStyle.iconStyle,
      dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
      menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
      underline: SizedBox.shrink(),
      items: widget.controller.normalPrinterTextSize
          .map(
            (paperSize) => DropdownMenuItem(
              child: Text(paperSize),
              value: paperSize.toUpperCase(),
            ),
          )
          .toList(),
      value: selectedValue,
      onChanged: (newValue) => setState(() {
        widget.controller.drawerSettings["printer_settings"]?["normal_printer"]
            ?["text_size"] = newValue;
        widget.controller.update();
      }),
    );
  }
}

class _ThermalPrinterTab extends StatefulWidget {
  const _ThermalPrinterTab({super.key, required this.controller});
  final InvoicePrintSettingController controller;

  @override
  State<_ThermalPrinterTab> createState() => _ThermalPrinterTabState();
}

class _ThermalPrinterTabState extends State<_ThermalPrinterTab> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: REdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Container(
            color: Color(0xffDFE7FF),
            padding: REdgeInsets.symmetric(horizontal: 4),
            child: Text(
              'Thermal Printer Settings',
              style: AcnooTextStyle.kSubtitleText.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const RSizedBox(height: 4),

          Container(
            padding: REdgeInsets.fromLTRB(0, 16, 0, 16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AcnooAppColors.kLine,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    'Set default thermal printer',
                    style: AcnooDropdownStyle.textStyle,
                  ),
                ),
                Icon(
                  FeatherIcons.chevronRight,
                  color: AcnooAppColors.kParagraphColor,
                )
              ],
            ),
          ),

          ...widget.controller.drawerSettings["printer_settings"]!.entries
              .map((printer) {
            if (printer.value is! Map) {
              return _defaultPreviewDropdown(
                widget.controller
                    .drawerSettings["printer_settings"]!["default_preview"],
              ).marginOnly(bottom: 12);
            } else {
              return switch (printer.key) {
                "normal_printer" => SizedBox.shrink(),
                _ => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        color: Color(0xffDFE7FF),
                        padding: REdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          widget.controller.businessSettings.titleDict
                                  .getSettingsTitle(
                                ABSettingsType.INVOICE.titlePrefix +
                                    printer.key,
                              ) ??
                              'N/A',
                          style: AcnooTextStyle.kSubtitleText.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ),

                      // Printer Settings
                      Column(
                        children: (printer.value is! Map)
                            ? List.empty()
                            : (printer.value as Map<String, dynamic>)
                                .entries
                                .map(
                                  (printerProps) => Container(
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
                                        Text(
                                          widget.controller.businessSettings
                                                  .titleDict
                                                  .getSettingsTitle(
                                                ABSettingsType
                                                        .INVOICE.titlePrefix +
                                                    printerProps.key,
                                              ) ??
                                              'N/A',
                                          style: AcnooDropdownStyle.textStyle,
                                        ),
                                        switch (printer.key +
                                            "_" +
                                            printerProps.key) {
                                          "thermal_printer_paper_size" =>
                                            _thermalPrinterTextSizeDropdown(
                                              printerProps.value,
                                            ),
                                          _ => SizedBox.shrink(),
                                        }
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                      const RSizedBox(height: 24),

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
                          const RSizedBox(height: 4),
                          ...widget.controller.drawerSettings["company_info"]!
                              .entries
                              .map(
                            (entry) => (entry.value is bool)
                                ? BuildToggleRow(
                                    title: widget.controller.businessSettings
                                            .titleDict
                                            .getSettingsTitle(
                                          ABSettingsType.INVOICE.titlePrefix +
                                              entry.key,
                                        ) ??
                                        '',
                                    value: entry.value,
                                    onChanged: (value) => setState(() {
                                      widget.controller.drawerSettings[
                                          "company_info"]![entry.key] = value;
                                      widget.controller.update();
                                    }),
                                  )
                                : SizedBox.shrink(),
                          ),
                        ],
                      ),
                      const RSizedBox(height: 24),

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
                          const RSizedBox(height: 4),
                          ...widget.controller.drawerSettings["invoice_item"]!
                              .entries
                              .map(
                            (entry) => (entry.value is bool)
                                ? BuildToggleRow(
                                    title: widget.controller.businessSettings
                                            .titleDict
                                            .getSettingsTitle(
                                          ABSettingsType.INVOICE.titlePrefix +
                                              entry.key,
                                        ) ??
                                        '',
                                    value: entry.value,
                                    onChanged: (value) => setState(() {
                                      widget.controller.drawerSettings[
                                          "invoice_item"]![entry.key] = value;
                                      widget.controller.update();
                                    }),
                                  )
                                : SizedBox.shrink(),
                          ),
                        ],
                      ),
                      const RSizedBox(height: 24),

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
                          ...widget.controller.drawerSettings["action"]!.entries
                              .map(
                            (entry) => (entry.value is bool)
                                ? BuildToggleRow(
                                    title: widget.controller.businessSettings
                                            .titleDict
                                            .getSettingsTitle(
                                          ABSettingsType.INVOICE.titlePrefix +
                                              entry.key,
                                        ) ??
                                        '',
                                    value: entry.value,
                                    onChanged: (value) {
                                      widget.controller.drawerSettings[
                                          "action"]![entry.key] = value;
                                      widget.controller.update();
                                    },
                                  )
                                : SizedBox.shrink(),
                          ),
                        ],
                      ),
                      const RSizedBox(height: 24),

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
                          ...widget.controller
                              .drawerSettings["print_footer_settings"]!.entries
                              .map(
                            (entry) => (entry.value is bool)
                                ? Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(
                                        children: [
                                          Checkbox.adaptive(
                                            visualDensity: VisualDensity(
                                                horizontal: -4, vertical: -4),
                                            value: entry.value,
                                            onChanged: (value) => setState(() {
                                              widget.controller.drawerSettings[
                                                      "print_footer_settings"]![
                                                  entry.key] = value;
                                              widget.controller.update();
                                            }),
                                          ),
                                          Text(
                                            widget.controller.businessSettings
                                                    .titleDict
                                                    .getSettingsTitle(
                                                  ABSettingsType
                                                          .INVOICE.titlePrefix +
                                                      entry.key,
                                                ) ??
                                                '',
                                          )
                                        ],
                                      ),
                                      Visibility(
                                        visible:
                                            (entry.key == 'show_message_title')
                                                ? entry.value
                                                : false,
                                        child: Padding(
                                          padding: const EdgeInsets.all(8),
                                          child: TextFormField(
                                            controller: TextEditingController(
                                              text: widget.controller
                                                          .drawerSettings[
                                                      "print_footer_settings"]
                                                  ?["message_title"],
                                            ),
                                            decoration: InputDecoration(
                                              labelText: 'Enter title',
                                            ),
                                            onChanged: (value) =>
                                                widget.controller
                                                            .drawerSettings[
                                                        "print_footer_settings"]
                                                    ?["message_title"] = value,
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                        visible:
                                            (entry.key == 'show_custom_message')
                                                ? entry.value
                                                : false,
                                        child: Padding(
                                          padding: const EdgeInsets.all(8),
                                          child: TextFormField(
                                            controller: TextEditingController(
                                              text: widget.controller
                                                          .drawerSettings[
                                                      "print_footer_settings"]
                                                  ?["message_body"],
                                            ),
                                            decoration: InputDecoration(
                                              labelText: 'Enter message',
                                            ),
                                            onChanged: (value) =>
                                                widget.controller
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
                      const RSizedBox(height: 24),
                    ],
                  ),
              };
            }
          }),
        ],
      ),
    );
  }

  Widget _thermalPrinterTextSizeDropdown(String? selectedValue) {
    return DropdownButton2(
      style: AcnooDropdownStyle.textStyle,
      iconStyleData: AcnooDropdownStyle.iconStyle,
      dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
      menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
      underline: SizedBox.shrink(),
      items: widget.controller.thermalPrinterPaperSize
          .map(
            (paperSize) => DropdownMenuItem(
              child: Text(paperSize),
              value: paperSize.toUpperCase(),
            ),
          )
          .toList(),
      value: selectedValue,
      onChanged: (newValue) => setState(() {
        widget.controller.drawerSettings["printer_settings"]?["thermal_printer"]
            ?["paper_size"] = newValue;
        widget.controller.update();
      }),
    );
  }

  Widget _defaultPreviewDropdown(String? value) {
    bool _isThermalDefault = value == "Thermal";
    return BuildToggleRow(
      title: "Set default thermal printer",
      value: _isThermalDefault,
      onChanged: (value) => setState(() {
        if (value) {}
      }),
    );

    // DropdownButton2(
    //   style: AcnooDropdownStyle.textStyle,
    //   iconStyleData: AcnooDropdownStyle.iconStyle,
    //   dropdownStyleData: AcnooDropdownStyle.dropdownStyle,
    //   menuItemStyleData: AcnooDropdownStyle.menuItemStyle,
    //   underline: SizedBox.shrink(),
    //   items: [
    //     "A4",
    //     "Thermal",
    //   ]
    //       .map(
    //         (preview) => DropdownMenuItem(
    //           child: Text(preview),
    //           value: preview.toUpperCase(),
    //         ),
    //       )
    //       .toList(),
    //   value: selectedValue,
    //   onChanged: (newValue) => setState(() {
    //     widget.controller.drawerSettings['printer_settings']
    //         ?['default_preview'] = newValue;
    //     widget.controller.update();
    //   }),
    // );
  }
}
