part of 'sale_purchase_inv_page.dart';

class ItemTransferInvoicePage {
  final pw.PageTheme pageTheme;
  final StockTransferHeaderPDFModel invoiceModel;
  final InvoicePrintSettingsModel settingsModel;
  ItemTransferInvoicePage({
    required this.pageTheme,
    required this.invoiceModel,
    required this.settingsModel,
  });

  Size _pageSize() => Size(pageTheme.pageFormat.availableWidth,
      pageTheme.pageFormat.availableHeight);

  Future<Uint8List?> _getNetworkImage(String? imageURL) async {
    if (imageURL == null) return null;

    try {
      final List<int> responseBytes = await http.readBytes(Uri.parse(imageURL));
      return Uint8List.fromList(responseBytes);
    } catch (e) {
      return null;
    }
  }

  Future<pw.MultiPage> getPage() async {
    final _companyLogo = await _getNetworkImage(
      invoiceModel.companyInfoPDFModel?.companyLogoUrl,
    );
    return pw.MultiPage(
      pageTheme: pageTheme,
      build: (context) => <pw.Widget>[
        // Company Header
        pw.Padding(
          padding: pw.EdgeInsets.only(bottom: _pageSize().height * 0.016),
          child: __CompanyHeader(
            _pageSize(),
            settingsModel.printerSettings.normalPrinter.textSize,
            companyLogo:
                _companyLogo == null ? null : pw.MemoryImage(_companyLogo),
            companyName: invoiceModel.companyInfoPDFModel?.companyName,
            companyMobile: invoiceModel.companyInfoPDFModel?.companyMobile,
            companyEmail: invoiceModel.companyInfoPDFModel?.companyEmail,
            companyAddress: invoiceModel.companyInfoPDFModel?.companyAddress,
            showCompanyLogo: settingsModel.companyInfo.showLogo,
            showCompanyEmail: settingsModel.companyInfo.showEmail,
            showCompanyMobile: settingsModel.companyInfo.showMobile,
            showCompanyAddress: settingsModel.companyInfo.showAddress,
          ),
        ),

        // Customer & Invoice Info
        __ItemTransferInvoiceHeader(
          _pageSize(),
          settingsModel.printerSettings.normalPrinter.textSize,
          invoiceNumber: invoiceModel.transferInvoice,
          fromWarehouseName: invoiceModel.fromWarehouseName,
          fromWarehouseAddress: invoiceModel.fromWarehouseAddress,
          fromWarehouseMobile: invoiceModel.toWarehousePhone,
          toWarehouseName: invoiceModel.toWarehouseName,
          toWarehouseAddress: invoiceModel.toWarehouseAddress,
          toWarehouseMobile: invoiceModel.toWarehousePhone,
        ),
        pw.SizedBox(height: _pageSize().height * 0.016),

        // Items Table
        __InvoiceItemsTable(
          _pageSize(),
          showItemDiscount: settingsModel.invoiceItem.showItemDiscount,
          showItemWarranty: settingsModel.invoiceItem.showItemWarranty,
          currency: settingsModel.companyInfo.currency,
          overViewPDFModel: InvoiceOverViewPDFModel(
            items: invoiceModel.items,
          ),
        ),
        pw.SizedBox(height: _pageSize().width * (0.006 * 0.65)),

        // Items Calculation
        pw.Row(children: [
          pw.Spacer(flex: 3),
          pw.Expanded(
            flex: 1,
            child: pw.Column(children: [
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'Total Qty',
                    style: pw.Theme.of(context).paragraphStyle,
                  ),
                  pw.Text(
                    nfu.addCommaSeparator(invoiceModel.totalQty),
                    textAlign: pw.TextAlign.end,
                    style: pw.Theme.of(context).paragraphStyle,
                  )
                ],
              ),
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'Total Stock Value',
                    style: pw.Theme.of(context).paragraphStyle,
                  ),
                  pw.Text(
                    "${settingsModel.companyInfo.currency}${nfu.addCommaSeparator(invoiceModel.totalStockValue)}",
                    textAlign: pw.TextAlign.end,
                    style: pw.Theme.of(context).paragraphStyle,
                  )
                ],
              ),
            ]),
          ),
        ]),
        pw.SizedBox(height: _pageSize().width * (0.006 * 0.65)),
      ],
      footer: (context) => __InvoiceFooter(
        _pageSize(),
        showMessageTitle: false,
        showCustomMessage: false,
        // showMessageTitle: settingsModel
        //     .printerSettings.normalPrinter.printFooterSettings.showMessageTitle,
        // showCustomMessage: settingsModel.printerSettings.normalPrinter
        //     .printFooterSettings.showCustomMessage,
        // messageTitle: settingsModel.printerSettings.normalPrinter
        //     .printFooterSettings.customMessagePDFModel?.messageTitle,
        // customMessage: settingsModel.printerSettings.normalPrinter
        //     .printFooterSettings.customMessagePDFModel?.customMessage,
        leftSignatureType: 'Form Warehouse Signature',
        rightSignatureType: 'To Warehouse Signature',
      ),
    );
  }
}

class __ItemTransferInvoiceHeader extends pw.StatelessWidget {
  __ItemTransferInvoiceHeader(
    this.pageSize,
    this.pdfTextSize, {
    this.invoiceNumber,
    // From Warehouse Props
    this.fromWarehouseName,
    this.fromWarehouseMobile,
    this.fromWarehouseAddress,

    // To Warehouse Props
    this.toWarehouseName,
    this.toWarehouseMobile,
    this.toWarehouseAddress,
  });

  final Size pageSize;
  final PDFTextSizes pdfTextSize;
  final String? invoiceNumber;
  // From Warehouse Info
  final String? fromWarehouseName;
  final String? fromWarehouseMobile;
  final String? fromWarehouseAddress;

  // To Warehouse Info
  final String? toWarehouseName;
  final String? toWarehouseMobile;
  final String? toWarehouseAddress;

  pw.TextStyle _labelStyle(pw.Context context) =>
      pw.Theme.of(context).paragraphStyle.copyWith(
            fontWeight: pw.FontWeight.bold,
          );
  pw.TextStyle _valueStyle(pw.Context context) =>
      pw.Theme.of(context).paragraphStyle.copyWith(
            lineSpacing: 0.25,
          );

  @override
  pw.Widget build(pw.Context context) {
    final Map<String, String?> _fromWarehouse = {
      "Name": fromWarehouseName,
      "Mobile": fromWarehouseMobile,
      "Address": fromWarehouseAddress,
    };

    final Map<String, String?> _toWarehouse = {
      "Name": toWarehouseName,
      "Mobile ": toWarehouseMobile,
      "Address": toWarehouseAddress,
    };
    return pw.Column(
      children: [
        pw.Text(
          "Invoice ID: #${invoiceNumber ?? "N/A"}",
          style: pw.Theme.of(context).header5.copyWith(
                fontWeight: pw.FontWeight.bold,
                fontSize: 14,
              ),
        ),
        pw.SizedBox(height: pageSize.height * 0.01),
        pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            // From Warehouse Info
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'From',
                  style: pw.Theme.of(context).header2.copyWith(
                        fontWeight: pw.FontWeight.normal,
                        fontSize: 14,
                      ),
                ),
                pw.SizedBox(height: pageSize.height * 0.004),
                ..._fromWarehouse.entries.map(
                  (fromWarehouse) => pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.SizedBox(
                        width: pageSize.width *
                            (0.070 *
                                switch (pdfTextSize) {
                                  PDFTextSizes.SMALL => 1.35,
                                  PDFTextSizes.MEDIUM => 1.65,
                                  PDFTextSizes.LARGE => 1.85,
                                }),
                        child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              fromWarehouse.key,
                              style: _labelStyle(context),
                            ),
                            pw.Text(": ", style: _labelStyle(context)),
                          ],
                        ),
                      ),
                      pw.ConstrainedBox(
                        constraints: const pw.BoxConstraints(
                          minWidth: 20,
                          maxWidth: 200,
                        ),
                        child: pw.Text(
                          fromWarehouse.value ?? 'N/A',
                          style: _valueStyle(context),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),

            // To Warehouse
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'To',
                  style: pw.Theme.of(context).header2.copyWith(
                        fontWeight: pw.FontWeight.normal,
                        fontSize: 14,
                      ),
                ),
                pw.SizedBox(height: pageSize.height * 0.004),
                ..._toWarehouse.entries.map(
                  (toWarehouse) => pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.SizedBox(
                        width: pageSize.width *
                            (0.070 *
                                switch (pdfTextSize) {
                                  PDFTextSizes.SMALL => 1.35,
                                  PDFTextSizes.MEDIUM => 1.65,
                                  PDFTextSizes.LARGE => 1.85,
                                }),
                        child: pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              toWarehouse.key,
                              style: _labelStyle(context),
                            ),
                            pw.Text(": ", style: _labelStyle(context)),
                          ],
                        ),
                      ),
                      pw.ConstrainedBox(
                        constraints: pw.BoxConstraints(
                          minWidth: 20,
                          maxWidth: switch (pdfTextSize) {
                            PDFTextSizes.SMALL => 200,
                            PDFTextSizes.MEDIUM => 180,
                            PDFTextSizes.LARGE => 170,
                          },
                        ),
                        child: pw.Text(
                          toWarehouse.value ?? 'N/A',
                          style: _valueStyle(context),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            )
          ],
        ),
      ],
    );
  }
}
