part of 'sale_purchase_inv_page.dart';

class DueReceiptPage {
  final pw.PageTheme pageTheme;
  final DueCollectionReceiptPDFModel receiptPDFModel;
  final InvoicePrintSettingsModel settingsModel;
  DueReceiptPage({
    required this.pageTheme,
    required this.receiptPDFModel,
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
      receiptPDFModel.companyInfoPDFModel?.companyLogoUrl,
    );

    final _totalAmount =
        receiptPDFModel.collectionAmount?.fold<num>(0, (p, eV) => p + eV);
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
            companyName: receiptPDFModel.companyInfoPDFModel?.companyName,
            companyMobile: receiptPDFModel.companyInfoPDFModel?.companyMobile,
            companyEmail: receiptPDFModel.companyInfoPDFModel?.companyEmail,
            companyAddress: receiptPDFModel.companyInfoPDFModel?.companyAddress,
            showCompanyLogo: settingsModel.companyInfo.showLogo,
            showCompanyEmail: settingsModel.companyInfo.showEmail,
            showCompanyMobile: settingsModel.companyInfo.showMobile,
            showCompanyAddress: settingsModel.companyInfo.showAddress,
          ),
        ),

        // Customer & Invoice Info
        __InvoiceHeader(
          _pageSize(),
          flagTitle: 'Receipt',
          settingsModel.printerSettings.normalPrinter.textSize,
          customerName: receiptPDFModel.invoiceHeaderPDFModel?.customerName,
          customerMobile: receiptPDFModel.invoiceHeaderPDFModel?.customerMobile,
          customerAddress:
              receiptPDFModel.invoiceHeaderPDFModel?.customerAddress,
          customerRemarks:
              receiptPDFModel.invoiceHeaderPDFModel?.customerRemarks,
          invoiceNo: receiptPDFModel.invoiceHeaderPDFModel?.invoiceNo,
          date: receiptPDFModel.invoiceHeaderPDFModel?.date,
          billType: receiptPDFModel.invoiceHeaderPDFModel?.billType,
          receivedBy: receiptPDFModel.invoiceHeaderPDFModel?.receivedBy,
        ),
        pw.SizedBox(height: _pageSize().height * 0.016),

        pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: <pw.Widget>[
            pw.Container(
              padding: pw.EdgeInsets.all(_pageSize().width * 0.008),
              decoration: const pw.BoxDecoration(
                color: PdfColors.blueGrey100,
              ),
              child: pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'Description',
                    style: pw.Theme.of(context).header3.copyWith(),
                  ),
                  pw.Text(
                    'Amount',
                    style: pw.Theme.of(context).header3.copyWith(),
                  )
                ],
              ),
            ),
            pw.SizedBox(height: _pageSize().height * 0.0125),
            if (receiptPDFModel.description?.length ==
                receiptPDFModel.collectionAmount?.length)
              ...List.generate(receiptPDFModel.collectionAmount?.length ?? 0,
                  (index) {
                final _description = receiptPDFModel.description?[index];
                final _amount = receiptPDFModel.collectionAmount?[index];
                return pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      _description ?? 'N/A',
                      style: pw.Theme.of(context).header3.copyWith(),
                    ),
                    pw.Text(
                      "${settingsModel.companyInfo.currency}${nfu.addCommaSeparator(_amount)}",
                      style: pw.Theme.of(context).header3.copyWith(),
                    )
                  ],
                );
              }),
            pw.SizedBox(height: _pageSize().height * 0.024),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Expanded(
                  child: pw.Text(
                    "${settingsModel.companyInfo.currency}${nfu.numberToWords(_totalAmount ?? 0)}",
                    textAlign: pw.TextAlign.start,
                    style: pw.Theme.of(context).header3.copyWith(),
                  ),
                ),
                pw.Expanded(
                  child: pw.Text(
                    "${settingsModel.companyInfo.currency}${nfu.addCommaSeparator(_totalAmount)}",
                    textAlign: pw.TextAlign.end,
                    style: pw.Theme.of(context).header3.copyWith(),
                  ),
                )
              ],
            ),
            pw.SizedBox(height: _pageSize().height * 0.024),
            pw.Text(
              "Note : ${receiptPDFModel.note ?? 'N/A'}",
              textAlign: pw.TextAlign.start,
              style: pw.Theme.of(context).paragraphStyle,
            )
          ],
        )
      ],
      footer: (context) => __InvoiceFooter(
        _pageSize(),
        showMessageTitle: settingsModel
            .printerSettings.normalPrinter.printFooterSettings.showMessageTitle,
        showCustomMessage: settingsModel.printerSettings.normalPrinter
            .printFooterSettings.showCustomMessage,
        messageTitle: settingsModel.printerSettings.normalPrinter
            .printFooterSettings.customMessagePDFModel?.messageTitle,
        customMessage: settingsModel.printerSettings.normalPrinter
            .printFooterSettings.customMessagePDFModel?.customMessage,
      ),
    );
  }
}
