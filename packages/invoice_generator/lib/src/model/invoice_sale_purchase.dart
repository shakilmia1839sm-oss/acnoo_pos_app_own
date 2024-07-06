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
  final String? companyLogoUrl;
  final String? companyName;
  final String? companyAddress;
  final String? companyMobile;
  final String? companyEmail;

  CompanyInfoPDFModel({
    this.companyLogoUrl,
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
  final String? invoiceFlag;

  final String? invoiceNo;
  final DateTime? date;
  final int? billType;
  final String? soldBy;
  final String? saleBy;
  final String? receivedBy;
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
    this.receivedBy,
    this.invoiceFlag,
  });
}

class InvoiceOverViewPDFModel {
  final num? invoiceSubtotal;
  final num? invoiceDiscount;
  final num? invoiceDiscountPercentage;
  final num? invoiceVat;
  final num? invoiceVatPercentage;
  final num? invoiceServiceCharge;
  final num? invoiceGrandTotal;
  final List<InvoiceItemPDFModel>? items;

  final num? paidAmount;
  final num? previousDueAmount;
  final num? currentDueAmount;
  InvoiceOverViewPDFModel({
    this.invoiceSubtotal,
    this.invoiceDiscount,
    this.invoiceDiscountPercentage,
    this.invoiceVat,
    this.invoiceVatPercentage,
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
  final List<String>? serialNo;
  final String? warranty;
  final num? discount;
  final bool isPercentDiscount;
  final int? quantity;
  final num? unitPrice;
  final num? subtotalAmount;
  InvoiceItemPDFModel({
    this.itemName,
    this.serialNo,
    this.warranty,
    this.discount,
    required this.isPercentDiscount,
    this.quantity,
    this.unitPrice,
    this.subtotalAmount,
  });
}

class DueCollectionReceiptPDFModel {
  final CompanyInfoPDFModel? companyInfoPDFModel;
  final InvoiceHeaderPDFModel? invoiceHeaderPDFModel;
  final List<num>? collectionAmount;
  final List<String>? description;
  final String? note;

  DueCollectionReceiptPDFModel({
    this.companyInfoPDFModel,
    this.invoiceHeaderPDFModel,
    this.collectionAmount,
    this.description,
    this.note,
  });
}

class StockTransferHeaderPDFModel {
  final CompanyInfoPDFModel? companyInfoPDFModel;
  final String transferInvoice;
  final String fromWarehouseName;
  final String fromWarehousePhone;
  final String fromWarehouseAddress;
  final String toWarehouseName;
  final String toWarehousePhone;
  final String toWarehouseAddress;
  final List<InvoiceItemPDFModel>? items;
  final num totalQty;
  final num totalStockValue;

  StockTransferHeaderPDFModel({
    this.companyInfoPDFModel,
    required this.transferInvoice,
    required this.fromWarehouseName,
    required this.fromWarehousePhone,
    required this.fromWarehouseAddress,
    required this.toWarehouseName,
    required this.toWarehousePhone,
    required this.toWarehouseAddress,
    this.items,
    required this.totalQty,
    required this.totalStockValue,
  });
}
