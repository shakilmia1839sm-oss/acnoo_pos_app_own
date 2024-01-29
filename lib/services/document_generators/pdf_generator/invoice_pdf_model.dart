class SalePurcahsePDFModel {
  final CompanyInfoPDFModel? companyInfoPDFModel;
  final InvoiceHeaderPDFModel? invoiceHeaderPDFModel;
  final InvoiceOverViewPDFModel? invoiceOverViewPDFModel;

  SalePurcahsePDFModel({
    this.companyInfoPDFModel,
    this.invoiceHeaderPDFModel,
    this.invoiceOverViewPDFModel,
  });
}

class CompanyInfoPDFModel {
  final String? companyName;
  final String? companyAddress;
  final String? companyMobile;
  final String? companyEmail;

  CompanyInfoPDFModel({
    this.companyName,
    this.companyAddress,
    this.companyMobile,
    this.companyEmail,
  });
}

class InvoiceHeaderPDFModel {
  final String? customerName;
  final String? customerMobile;
  final String? customerAddress;
  final String? customerRemarks;

  final String? invoiceNo;
  final String? date;
  final String? billType;
  final String? soldBy;
  final String? saleBy;
  InvoiceHeaderPDFModel({
    this.customerName,
    this.customerMobile,
    this.customerAddress,
    this.customerRemarks,
    this.invoiceNo,
    this.date,
    this.billType,
    this.soldBy,
    this.saleBy,
  });
}

class InvoiceOverViewPDFModel {
  final num? invoiceSubtotal;
  final num? invoiceDiscount;
  final num? invoiceVat;
  final num? invoiceServiceCharge;
  final num? invoiceGrandTotal;
  final List<InvoiceItemPDFModel>? items;

  final num? paidAmount;
  final num? previousDueAmount;
  final num? currentDueAmount;
  InvoiceOverViewPDFModel({
    this.invoiceSubtotal,
    this.invoiceDiscount,
    this.invoiceVat,
    this.invoiceServiceCharge,
    this.invoiceGrandTotal,
    this.paidAmount,
    this.previousDueAmount,
    this.currentDueAmount,
    this.items,
  });
}

class InvoiceItemPDFModel {
  final String? itemName;
  final String? warranty;
  final int? quantity;
  final num? unitPrice;
  final num? subtotalAmount;
  InvoiceItemPDFModel({
    this.itemName,
    this.warranty,
    this.quantity,
    this.unitPrice,
    this.subtotalAmount,
  });
}
