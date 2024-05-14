import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../model/invoice_sale_purchase.dart';
import '../model/invoice_settings_model.dart';
import 'sale_purchase_inv_page.dart';

class InvoicePDFGenerator {
  static Future<String?> generateInvoicePDF({
    SalePurcahsePDFModel? invoiceModel,
    required InvoicePrintSettingsModel settingsModel,
  }) async {
    if (invoiceModel == null) return null;
    final pw.Document _document = pw.Document();
    const PdfPageFormat _pageFormat = PdfPageFormat.a4;

    final _page = await SalePurchaseInvoicePage(
      pageTheme: await _pageTheme(
        _pageFormat,
        settingsModel.printerSettings.normalPrinter.textSize,
      ),
      invoiceModel: invoiceModel,
      settingsModel: settingsModel,
    ).getPage();

    //------------------Save PDF------------------//
    _document.addPage(_page);
    final _savePATH = await getTemporaryDirectory();

    final String _fileName =
        '${_savePATH.path}${(invoiceModel.invoiceHeaderPDFModel?.invoiceNo) ?? 'Invoice_${DateFormat('dd MMM yyyy').format(DateTime.now())}'}_${settingsModel.printerSettings.normalPrinter.textSize.name}.pdf';

    print(_fileName);
    final File _file = File(_fileName);
    File _invoicePDFFile = await _file.writeAsBytes(await _document.save());
    return _invoicePDFFile.path;
    //------------------Save PDF------------------//
  }

  static Future<pw.PageTheme> _pageTheme(
    PdfPageFormat format,
    PDFTextSizes fontSizes,
  ) async {
    final _newFormat = format.copyWith(
      marginLeft: 24,
      marginTop: 16,
      marginRight: 14,
      marginBottom: 6,
    );

    return pw.PageTheme(
      pageFormat: _newFormat,
      theme: pw.ThemeData(
        header1: pw.TextStyle(
          font: await PdfGoogleFonts.interBold(),
          fontSize: switch (fontSizes) {
            PDFTextSizes.SMALL => 20,
            PDFTextSizes.MEDIUM => 22,
            PDFTextSizes.LARGE => 24,
          }, // Default 18
          fontFallback: [
            await PdfGoogleFonts.notoSansBengaliMedium(),
            await PdfGoogleFonts.notoSansArabicMedium(),
            await PdfGoogleFonts.notoSansRegular(),
          ],
        ),
        header2: pw.TextStyle(
          font: await PdfGoogleFonts.interBold(),
          fontSize: switch (fontSizes) {
            PDFTextSizes.SMALL => 8,
            PDFTextSizes.MEDIUM => 10,
            PDFTextSizes.LARGE => 12,
          }, // Default 18
          fontFallback: [
            await PdfGoogleFonts.notoSansBengaliMedium(),
            await PdfGoogleFonts.notoSansArabicMedium(),
            await PdfGoogleFonts.notoSansRegular(),
          ],
        ),
        header3: pw.TextStyle(
          font: await PdfGoogleFonts.interSemiBold(),
          fontSize: switch (fontSizes) {
            PDFTextSizes.SMALL => 10,
            PDFTextSizes.MEDIUM => 12,
            PDFTextSizes.LARGE => 13,
          }, // Default 15.60,
          fontFallback: [
            await PdfGoogleFonts.notoSansBengaliMedium(),
            await PdfGoogleFonts.notoSansArabicMedium(),
            await PdfGoogleFonts.notoSansRegular(),
          ],
        ),
        header5: pw.TextStyle(
          font: await PdfGoogleFonts.interSemiBold(),
          fontSize: switch (fontSizes) {
            PDFTextSizes.SMALL => 8,
            PDFTextSizes.MEDIUM => 10,
            PDFTextSizes.LARGE => 14,
          }, // Default 13,
          fontFallback: [
            await PdfGoogleFonts.notoSansBengaliMedium(),
            await PdfGoogleFonts.notoSansArabicMedium(),
            await PdfGoogleFonts.notoSansRegular(),
          ],
        ),
        paragraphStyle: pw.TextStyle(
          font: await PdfGoogleFonts.interRegular(),
          fontSize: switch (fontSizes) {
            PDFTextSizes.SMALL => 8,
            PDFTextSizes.MEDIUM => 10,
            PDFTextSizes.LARGE => 11,
          }, // Default 12,
          fontFallback: [
            await PdfGoogleFonts.notoSansBengaliMedium(),
            await PdfGoogleFonts.notoSansArabicMedium(),
            await PdfGoogleFonts.notoSansRegular(),
          ],
        ),
      ),
    );
  }

  static Future<String?> generateReceiptPDF({
    DueCollectionReceiptPDFModel? receiptPDFModel,
    required InvoicePrintSettingsModel settingsModel,
  }) async {
    if (receiptPDFModel == null) return null;

    final pw.Document _document = pw.Document();
    const PdfPageFormat _pageFormat = PdfPageFormat.a4;

    final _page = await DueReceiptPage(
      pageTheme: await _pageTheme(
        _pageFormat,
        settingsModel.printerSettings.normalPrinter.textSize,
      ),
      receiptPDFModel: receiptPDFModel,
      settingsModel: settingsModel,
    ).getPage();

    //------------------Save PDF------------------//
    _document.addPage(_page);
    final _savePATH = await getTemporaryDirectory();

    final String _fileName =
        '${_savePATH.path}${(receiptPDFModel.invoiceHeaderPDFModel?.invoiceNo) ?? 'Receipt_${DateFormat('dd MMM yyyy').format(DateTime.now())}'}_${settingsModel.printerSettings.normalPrinter.textSize.name}.pdf';

    print(_fileName);
    final File _file = File(_fileName);
    File _invoicePDFFile = await _file.writeAsBytes(await _document.save());
    return _invoicePDFFile.path;
    //------------------Save PDF------------------//
  }

  static Future<String?> generateStockTransferInvoice({
    StockTransferHeaderPDFModel? invoiceModel,
    required InvoicePrintSettingsModel settingsModel,
  }) async {
    if (invoiceModel == null) return null;
    final pw.Document _document = pw.Document();
    const PdfPageFormat _pageFormat = PdfPageFormat.a4;

    final _page = await ItemTransferInvoicePage(
      pageTheme: await _pageTheme(
        _pageFormat,
        settingsModel.printerSettings.normalPrinter.textSize,
      ),
      invoiceModel: invoiceModel,
      settingsModel: settingsModel,
    ).getPage();

    //------------------Save PDF------------------//
    _document.addPage(_page);
    final _savePATH = await getTemporaryDirectory();

    final String _fileName =
        '${_savePATH.path}${(invoiceModel.transferInvoice)}_${settingsModel.printerSettings.normalPrinter.textSize.name}.pdf';

    print(_fileName);
    final File _file = File(_fileName);
    File _invoicePDFFile = await _file.writeAsBytes(await _document.save());
    return _invoicePDFFile.path;
    //------------------Save PDF------------------//
  }
}
