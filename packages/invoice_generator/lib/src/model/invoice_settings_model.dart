class InvoicePrintSettingsModel {
  final PrintCompanyInfo companyInfo;
  final PrinterSettings printerSettings;
  final PrintInvoiceItem invoiceItem;
  final PrintAction action;

  const InvoicePrintSettingsModel({
    required this.companyInfo,
    required this.printerSettings,
    required this.invoiceItem,
    required this.action,
  });
}

class PrintAction {
  bool normalPrint;
  bool thermalPrinter;
  bool invoiceShare;

  PrintAction({
    this.normalPrint = true,
    this.thermalPrinter = true,
    this.invoiceShare = true,
  });
}

class PrintCompanyInfo {
  bool showLogo;
  bool showMobile;
  bool showAddress;
  bool showEmail;
  String currency;

  PrintCompanyInfo({
    this.showLogo = true,
    this.showMobile = true,
    this.showAddress = true,
    this.showEmail = true,
    this.currency = "\$",
  });
}

class PrintInvoiceItem {
  bool showItemWarranty;
  bool showItemDiscount;
  bool showInvoiceCurrentDue;
  bool showInvoiceDiscount;
  bool showInvoicePreviousDue;
  bool showInvoiceServiceCharge;
  bool showInvoiceVat;

  PrintInvoiceItem({
    this.showItemWarranty = true,
    this.showItemDiscount = true,
    this.showInvoiceCurrentDue = true,
    this.showInvoiceDiscount = true,
    this.showInvoicePreviousDue = true,
    this.showInvoiceServiceCharge = true,
    this.showInvoiceVat = true,
  });
}

class PrinterSettings {
  NormalPrinter normalPrinter;
  ThermalPrinter thermalPrinter;

  PrinterSettings({
    required this.normalPrinter,
    required this.thermalPrinter,
  });
}

class NormalPrinter {
  String paperSize;
  PDFTextSizes textSize;
  PrintFooterSettings printFooterSettings;

  NormalPrinter({
    required this.paperSize,
    this.textSize = PDFTextSizes.MEDIUM,
    required this.printFooterSettings,
  });
}

class ThermalPrinter {
  String paperSize;

  ThermalPrinter({
    required this.paperSize,
  });
}

class CustomMessagePDFModel {
  final String? messageTitle;
  final String? customMessage;

  CustomMessagePDFModel({
    this.messageTitle,
    this.customMessage,
  });
}

class PrintFooterSettings {
  final CustomMessagePDFModel? customMessagePDFModel;
  final bool showMessageTitle;
  final bool showCustomMessage;
  PrintFooterSettings({
    this.customMessagePDFModel,
    this.showMessageTitle = false,
    this.showCustomMessage = false,
  });
}

enum PDFTextSizes { SMALL, MEDIUM, LARGE }
