class InvoicePrintSettingsModel {
  final PDFTextSizes pdfTextSize;
  const InvoicePrintSettingsModel({
    this.pdfTextSize = PDFTextSizes.MEDIUM,
  });
}

enum PDFTextSizes { SMALL, MEDIUM, LARGE }
