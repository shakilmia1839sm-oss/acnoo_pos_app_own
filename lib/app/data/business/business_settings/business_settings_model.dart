class BusinessSettingsModel {
  bool? success;
  Message? message;
  Data? data;

  BusinessSettingsModel({this.success, this.message, this.data});

  factory BusinessSettingsModel.fromJson(Map<String, dynamic> json) =>
      BusinessSettingsModel(
        success: json["success"],
        message:
            json["message"] == null ? null : Message.fromJson(json["message"]),
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message?.toJson(),
        "data": data?.toJson(),
      };
}

class Data {
  int? id;
  int? businessId;
  String? key;
  BaseSettings? baseSettings;
  DateTime? createdAt;
  DateTime? updatedAt;

  Data({
    this.id,
    this.businessId,
    this.key,
    this.baseSettings,
    this.createdAt,
    this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        businessId: json["business_id"],
        key: json["key"],
        baseSettings:
            json["value"] == null ? null : BaseSettings.fromJson(json["value"]),
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "key": key,
        "value": baseSettings?.toJson(),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class BaseSettings {
  Product? product;
  Prefix? prefix;
  SaleSettings? saleSettings;
  PurchaseSettings? purchaseSettings;
  PartySettings? partySettings;
  InvoicePrintSettings? invoicePrintSettings;
  SmsSettings? smsSettings;
  OnlineStoreSettings? onlineStoreSettings;

  BaseSettings({
    this.product,
    this.prefix,
    this.saleSettings,
    this.purchaseSettings,
    this.partySettings,
    this.invoicePrintSettings,
    this.smsSettings,
    this.onlineStoreSettings,
  });

  factory BaseSettings.fromJson(Map<String, dynamic> json) => BaseSettings(
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
        prefix: json["prefix"] == null ? null : Prefix.fromJson(json["prefix"]),
        saleSettings: json["sale_settings"] == null
            ? null
            : SaleSettings.fromJson(json["sale_settings"]),
        purchaseSettings: json["purchase_settings"] == null
            ? null
            : PurchaseSettings.fromJson(json["purchase_settings"]),
        partySettings: json["party_settings"] == null
            ? null
            : PartySettings.fromJson(json["party_settings"]),
        invoicePrintSettings: json["invoice_print_settings"] == null
            ? null
            : InvoicePrintSettings.fromJson(json["invoice_print_settings"]),
        smsSettings: json["sms_settings"] == null
            ? null
            : SmsSettings.fromJson(json["sms_settings"]),
        onlineStoreSettings: json["online_store_settings"] == null
            ? null
            : OnlineStoreSettings.fromJson(json["online_store_settings"]),
      );

  Map<String, dynamic> toJson() => {
        "product": product?.toJson(),
        "prefix": prefix?.toJson(),
        "sale_settings": saleSettings?.toJson(),
        "purchase_settings": purchaseSettings?.toJson(),
        "party_settings": partySettings?.toJson(),
        "invoice_print_settings": invoicePrintSettings?.toJson(),
        "sms_settings": smsSettings?.toJson(),
        "online_store_settings": onlineStoreSettings?.toJson(),
      };
}

class InvoicePrintSettings {
  PrinterSettings? printerSettings;
  PrintFooterSettings? printFooterSettings;
  CompanyInfo? companyInfo;
  InvoiceItem? invoiceItem;
  Action? action;

  InvoicePrintSettings({
    this.printerSettings,
    this.printFooterSettings,
    this.companyInfo,
    this.invoiceItem,
    this.action,
  });

  factory InvoicePrintSettings.fromJson(Map<String, dynamic> json) =>
      InvoicePrintSettings(
        printerSettings: json["printer_settings"] == null
            ? null
            : PrinterSettings.fromJson(json["printer_settings"]),
        printFooterSettings: json["print_footer_settings"] == null
            ? null
            : PrintFooterSettings.fromJson(json["print_footer_settings"]),
        companyInfo: json["company_info"] == null
            ? null
            : CompanyInfo.fromJson(json["company_info"]),
        invoiceItem: json["invoice_item"] == null
            ? null
            : InvoiceItem.fromJson(json["invoice_item"]),
        action: json["action"] == null ? null : Action.fromJson(json["action"]),
      );

  Map<String, dynamic> toJson() => {
        "printer_settings": printerSettings?.toJson(),
        "print_footer_settings": printFooterSettings?.toJson(),
        "company_info": companyInfo?.toJson(),
        "invoice_item": invoiceItem?.toJson(),
        "action": action?.toJson(),
      };
}

class Action {
  bool? print;
  bool? posPrint;
  bool? share;

  Action({this.print, this.posPrint, this.share});

  factory Action.fromJson(Map<String, dynamic> json) => Action(
        print: json["print"],
        posPrint: json["pos_print"],
        share: json["share"],
      );

  Map<String, dynamic> toJson() => {
        "print": print,
        "pos_print": posPrint,
        "share": share,
      };
}

class CompanyInfo {
  bool? logo;
  bool? mobile;
  bool? address;
  bool? email;

  CompanyInfo({
    this.logo,
    this.mobile,
    this.address,
    this.email,
  });

  factory CompanyInfo.fromJson(Map<String, dynamic> json) => CompanyInfo(
        logo: json["logo"],
        mobile: json["mobile"],
        address: json["address"],
        email: json["email"],
      );

  Map<String, dynamic> toJson() => {
        "logo": logo,
        "mobile": mobile,
        "address": address,
        "email": email,
      };
}

class InvoiceItem {
  bool? warranty;
  bool? discount;
  bool? vat;

  InvoiceItem({
    this.warranty,
    this.discount,
    this.vat,
  });

  factory InvoiceItem.fromJson(Map<String, dynamic> json) => InvoiceItem(
        warranty: json["warranty"],
        discount: json["discount"],
        vat: json["vat"],
      );

  Map<String, dynamic> toJson() => {
        "warranty": warranty,
        "discount": discount,
        "vat": vat,
      };
}

class PrintFooterSettings {
  String? messageTitle;
  String? messageBody;
  bool? showMessageTitle;
  bool? showCustomMessage;

  PrintFooterSettings({
    this.messageTitle,
    this.messageBody,
    this.showMessageTitle,
    this.showCustomMessage,
  });

  factory PrintFooterSettings.fromJson(Map<String, dynamic> json) =>
      PrintFooterSettings(
        messageTitle: json["message_title"],
        messageBody: json["message_body"],
        showMessageTitle: json["show_message_title"],
        showCustomMessage: json["show_custom_message"],
      );

  Map<String, dynamic> toJson() => {
        "message_title": messageTitle,
        "message_body": messageBody,
        "show_message_title": showMessageTitle,
        "show_custom_message": showCustomMessage,
      };
}

class PrinterSettings {
  String? defaultPreview;
  NormalPrinter? normalPrinter;
  ThermalPrinter? thermalPrinter;

  PrinterSettings({
    this.defaultPreview,
    this.normalPrinter,
    this.thermalPrinter,
  });

  factory PrinterSettings.fromJson(Map<String, dynamic> json) =>
      PrinterSettings(
        defaultPreview: json["default_preview"],
        normalPrinter: json["normal_printer"] == null
            ? null
            : NormalPrinter.fromJson(json["normal_printer"]),
        thermalPrinter: json["thermal_printer"] == null
            ? null
            : ThermalPrinter.fromJson(json["thermal_printer"]),
      );

  Map<String, dynamic> toJson() => {
        "default_preview": defaultPreview,
        "normal_printer": normalPrinter?.toJson(),
        "thermal_printer": thermalPrinter?.toJson(),
      };
}

class NormalPrinter {
  String? paperSize;
  String? textSize;

  NormalPrinter({this.paperSize, this.textSize});

  factory NormalPrinter.fromJson(Map<String, dynamic> json) => NormalPrinter(
        paperSize: json["paper_size"],
        textSize: json["text_size"],
      );

  Map<String, dynamic> toJson() => {
        "paper_size": paperSize,
        "text_size": textSize,
      };
}

class ThermalPrinter {
  String? paperSize;

  ThermalPrinter({this.paperSize});

  factory ThermalPrinter.fromJson(Map<String, dynamic> json) => ThermalPrinter(
        paperSize: json["paper_size"],
      );

  Map<String, dynamic> toJson() => {
        "paper_size": paperSize,
      };
}

class OnlineStoreSettings {
  bool? acceptOnlineOrders;
  bool? deliveryCharges;
  bool? tax;
  bool? itemDiscount;
  bool? inStock;

  OnlineStoreSettings({
    this.acceptOnlineOrders,
    this.deliveryCharges,
    this.tax,
    this.itemDiscount,
    this.inStock,
  });

  factory OnlineStoreSettings.fromJson(Map<String, dynamic> json) =>
      OnlineStoreSettings(
        acceptOnlineOrders: json["accept_online_orders"],
        deliveryCharges: json["delivery_charges"],
        tax: json["tax"],
        itemDiscount: json["item_discount"],
        inStock: json["in_stock"],
      );

  Map<String, dynamic> toJson() => {
        "accept_online_orders": acceptOnlineOrders,
        "delivery_charges": deliveryCharges,
        "tax": tax,
        "item_discount": itemDiscount,
        "in_stock": inStock,
      };
}

class PartySettings {
  Balance? balance;
  Address? address;
  Reference? reference;

  PartySettings({this.balance, this.address, this.reference});

  factory PartySettings.fromJson(Map<String, dynamic> json) => PartySettings(
        balance:
            json["balance"] == null ? null : Balance.fromJson(json["balance"]),
        address:
            json["address"] == null ? null : Address.fromJson(json["address"]),
        reference: json["reference"] == null
            ? null
            : Reference.fromJson(json["reference"]),
      );

  Map<String, dynamic> toJson() => {
        "balance": balance?.toJson(),
        "address": address?.toJson(),
        "reference": reference?.toJson(),
      };
}

class Address {
  bool? address;
  bool? email;
  bool? nidPassport;

  Address({this.address, this.email, this.nidPassport});

  factory Address.fromJson(Map<String, dynamic> json) => Address(
        address: json["address"],
        email: json["email"],
        nidPassport: json["nid_passport"],
      );

  Map<String, dynamic> toJson() => {
        "address": address,
        "email": email,
        "nid_passport": nidPassport,
      };
}

class Balance {
  bool? creditLimit;
  bool? date;

  Balance({this.creditLimit, this.date});

  factory Balance.fromJson(Map<String, dynamic> json) => Balance(
        creditLimit: json["credit_limit"],
        date: json["date"],
      );

  Map<String, dynamic> toJson() => {
        "credit_limit": creditLimit,
        "date": date,
      };
}

class Reference {
  bool? reference;

  Reference({this.reference});

  factory Reference.fromJson(Map<String, dynamic> json) => Reference(
        reference: json["reference"],
      );

  Map<String, dynamic> toJson() => {
        "reference": reference,
      };
}

class Prefix {
  String? salePrefix;
  String? purchasePrefix;
  String? saleDuePrefix;
  String? purchaseDuePrefix;
  String? loanPrefix;
  String? saleReturnPrefix;
  String? purchaseReturnPrefix;
  String? stockTransferPrefix;
  bool? saleInvoicePrefix;
  bool? purchaseInvoicePrefix;
  bool? saleDueInvoicePrefix;
  bool? purchaseDueInvoicePrefix;
  bool? loanInvoicePrefix;
  bool? saleReturnInvoicePrefix;
  bool? purchaseReturnInvoicePrefix;
  bool? stockTransferInvoicePrefix;

  Prefix({
    this.salePrefix,
    this.purchasePrefix,
    this.saleDuePrefix,
    this.purchaseDuePrefix,
    this.loanPrefix,
    this.saleReturnPrefix,
    this.purchaseReturnPrefix,
    this.stockTransferPrefix,
    this.saleInvoicePrefix,
    this.purchaseInvoicePrefix,
    this.saleDueInvoicePrefix,
    this.purchaseDueInvoicePrefix,
    this.loanInvoicePrefix,
    this.saleReturnInvoicePrefix,
    this.purchaseReturnInvoicePrefix,
    this.stockTransferInvoicePrefix,
  });

  factory Prefix.fromJson(Map<String, dynamic> json) => Prefix(
        salePrefix: json["sale_prefix"],
        purchasePrefix: json["purchase_prefix"],
        saleDuePrefix: json["sale_due_prefix"],
        purchaseDuePrefix: json["purchase_due_prefix"],
        loanPrefix: json["loan_prefix"],
        saleReturnPrefix: json["sale_return_prefix"],
        purchaseReturnPrefix: json["purchase_return_prefix"],
        stockTransferPrefix: json["stock_transfer_prefix"],
        saleInvoicePrefix: json["sale_invoice_prefix"],
        purchaseInvoicePrefix: json["purchase_invoice_prefix"],
        saleDueInvoicePrefix: json["sale_due_invoice_prefix"],
        purchaseDueInvoicePrefix: json["purchase_due_invoice_prefix"],
        loanInvoicePrefix: json["loan_invoice_prefix"],
        saleReturnInvoicePrefix: json["sale_return_invoice_prefix"],
        purchaseReturnInvoicePrefix: json["purchase_return_invoice_prefix"],
        stockTransferInvoicePrefix: json["stock_transfer_invoice_prefix"],
      );

  Map<String, dynamic> toJson() => {
        "sale_prefix": salePrefix,
        "purchase_prefix": purchasePrefix,
        "sale_due_prefix": saleDuePrefix,
        "purchase_due_prefix": purchaseDuePrefix,
        "loan_prefix": loanPrefix,
        "sale_return_prefix": saleReturnPrefix,
        "purchase_return_prefix": purchaseReturnPrefix,
        "stock_transfer_prefix": stockTransferPrefix,
        "sale_invoice_prefix": saleInvoicePrefix,
        "purchase_invoice_prefix": purchaseInvoicePrefix,
        "sale_due_invoice_prefix": saleDueInvoicePrefix,
        "purchase_due_invoice_prefix": purchaseDueInvoicePrefix,
        "loan_invoice_prefix": loanInvoicePrefix,
        "sale_return_invoice_prefix": saleReturnInvoicePrefix,
        "purchase_return_invoice_prefix": purchaseReturnInvoicePrefix,
        "stock_transfer_invoice_prefix": stockTransferInvoicePrefix,
      };
}

class Product {
  ProductItemInfo? itemInfo;
  Price? price;
  TaxesDiscount? taxesDiscount;
  ProductVariation? variation;
  ItemStock? itemStock;
  BulkProduct? bulkProduct;
  Application? application;
  ScannerSettings? scannerSettings;

  Product({
    this.itemInfo,
    this.price,
    this.taxesDiscount,
    this.variation,
    this.itemStock,
    this.bulkProduct,
    this.application,
    this.scannerSettings,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        itemInfo: json["item_info"] == null
            ? null
            : ProductItemInfo.fromJson(json["item_info"]),
        price: json["price"] == null ? null : Price.fromJson(json["price"]),
        taxesDiscount: json["taxes_discount"] == null
            ? null
            : TaxesDiscount.fromJson(json["taxes_discount"]),
        variation: json["variation"] == null
            ? null
            : ProductVariation.fromJson(json["variation"]),
        itemStock: json["item_stock"] == null
            ? null
            : ItemStock.fromJson(json["item_stock"]),
        bulkProduct: json["bulk_product"] == null
            ? null
            : BulkProduct.fromJson(json["bulk_product"]),
        application: json["application"] == null
            ? null
            : Application.fromJson(json["application"]),
        scannerSettings: json["scanner_settings"] == null
            ? null
            : ScannerSettings.fromJson(json["scanner_settings"]),
      );

  Map<String, dynamic> toJson() => {
        "item_info": itemInfo?.toJson(),
        "price": price?.toJson(),
        "taxes_discount": taxesDiscount?.toJson(),
        "variation": variation?.toJson(),
        "item_stock": itemStock?.toJson(),
        "bulk_product": bulkProduct?.toJson(),
        "application": application?.toJson(),
        "scanner_settings": scannerSettings?.toJson(),
      };
}

class Application {
  bool? onlineSale;
  String? currencyId;
  bool? backup;
  String? backupDuration;
  bool? tinNumber;

  Application({
    this.onlineSale,
    this.currencyId,
    this.backup,
    this.backupDuration,
    this.tinNumber,
  });

  factory Application.fromJson(Map<String, dynamic> json) => Application(
        onlineSale: json["online_sale"],
        currencyId: json["currency_id"],
        backup: json["backup"],
        backupDuration: json["backup_duration"],
        tinNumber: json["tin_number"],
      );

  Map<String, dynamic> toJson() => {
        "online_sale": onlineSale,
        "currency_id": currencyId,
        "backup": backup,
        "backup_duration": backupDuration,
        "tin_number": tinNumber,
      };
}

class BulkProduct {
  bool? downloadForm;
  bool? uploadForm;

  BulkProduct({this.downloadForm, this.uploadForm});

  factory BulkProduct.fromJson(Map<String, dynamic> json) => BulkProduct(
        downloadForm: json["download_form"],
        uploadForm: json["upload_form"],
      );

  Map<String, dynamic> toJson() => {
        "download_form": downloadForm,
        "upload_form": uploadForm,
      };
}

class ProductItemInfo {
  bool? warehouse;
  bool? skuCode;
  bool? brand;
  bool? model;
  bool? shippingServiceCharge;
  bool? image;
  bool? warranty;
  bool? description;

  ProductItemInfo({
    this.warehouse,
    this.skuCode,
    this.brand,
    this.model,
    this.shippingServiceCharge,
    this.image,
    this.warranty,
    this.description,
  });

  factory ProductItemInfo.fromJson(Map<String, dynamic> json) =>
      ProductItemInfo(
        warehouse: json["warehouse"],
        skuCode: json["sku_code"],
        brand: json["brand"],
        model: json["model"],
        shippingServiceCharge: json["shipping_service_charge"],
        image: json["image"],
        warranty: json["warranty"],
        description: json["description"],
      );

  Map<String, dynamic> toJson() => {
        "warehouse": warehouse,
        "sku_code": skuCode,
        "brand": brand,
        "model": model,
        "shipping_service_charge": shippingServiceCharge,
        "image": image,
        "warranty": warranty,
        "description": description,
      };
}

class ItemStock {
  bool? unit;
  bool? serialNo;
  bool? freeQuantity;
  bool? lowQuantity;
  bool? expireDate;
  bool? manufacturer;
  bool? manufacturerDate;

  ItemStock({
    this.unit,
    this.serialNo,
    this.freeQuantity,
    this.lowQuantity,
    this.expireDate,
    this.manufacturer,
    this.manufacturerDate,
  });

  factory ItemStock.fromJson(Map<String, dynamic> json) => ItemStock(
        unit: json["unit"],
        serialNo: json["serial_no"],
        freeQuantity: json["free_quantity"],
        lowQuantity: json["low_quantity"],
        expireDate: json["expire_date"],
        manufacturer: json["manufacturer"],
        manufacturerDate: json["manufacturer_date"],
      );

  Map<String, dynamic> toJson() => {
        "unit": unit,
        "serial_no": serialNo,
        "free_quantity": freeQuantity,
        "low_quantity": lowQuantity,
        "expire_date": expireDate,
        "manufacturer": manufacturer,
        "manufacturer_date": manufacturerDate,
      };
}

class Price {
  bool? wholesalePrice;
  bool? dealerPrice;
  bool? productDiscount;

  Price({
    this.wholesalePrice,
    this.dealerPrice,
    this.productDiscount,
  });

  factory Price.fromJson(Map<String, dynamic> json) => Price(
        wholesalePrice: json["wholesale_price"],
        dealerPrice: json["dealer_price"],
        productDiscount: json["product_discount"],
      );

  Map<String, dynamic> toJson() => {
        "wholesale_price": wholesalePrice,
        "dealer_price": dealerPrice,
        "product_discount": productDiscount,
      };
}

class ScannerSettings {
  bool? barcodeScanner;
  bool? usbScanner;

  ScannerSettings({
    this.barcodeScanner,
    this.usbScanner,
  });

  factory ScannerSettings.fromJson(Map<String, dynamic> json) =>
      ScannerSettings(
        barcodeScanner: json["barcode_scanner"],
        usbScanner: json["usb_scanner"],
      );

  Map<String, dynamic> toJson() => {
        "barcode_scanner": barcodeScanner,
        "usb_scanner": usbScanner,
      };
}

class TaxesDiscount {
  bool? vatInvoice;
  bool? purchasePriceTax;
  bool? salePriceTax;

  TaxesDiscount({this.vatInvoice, this.purchasePriceTax, this.salePriceTax});

  factory TaxesDiscount.fromJson(Map<String, dynamic> json) => TaxesDiscount(
        vatInvoice: json["vat_invoice"],
        purchasePriceTax: json["purchase_price_tax"],
        salePriceTax: json["sale_price_tax"],
      );

  Map<String, dynamic> toJson() => {
        "vat_invoice": vatInvoice,
        "purchase_price_tax": purchasePriceTax,
        "sale_price_tax": salePriceTax,
      };
}

class ProductVariation {
  bool? variationMenu;
  bool? size;
  bool? color;
  bool? weight;
  bool? type;
  bool? capacity;
  bool? serialNo;

  ProductVariation({
    this.variationMenu,
    this.size,
    this.color,
    this.weight,
    this.type,
    this.capacity,
    this.serialNo,
  });

  factory ProductVariation.fromJson(Map<String, dynamic> json) =>
      ProductVariation(
        variationMenu: json["variation_menu"],
        size: json["size"],
        color: json["color"],
        weight: json["weight"],
        type: json["type"],
        capacity: json["capacity"],
        serialNo: json["serial_no"],
      );

  Map<String, dynamic> toJson() => {
        "variation_menu": variationMenu,
        "size": size,
        "color": color,
        "weight": weight,
        "type": type,
        "capacity": capacity,
        "serial_no": serialNo,
      };
}

class PurchaseSettings {
  TransactionHeader? transactionHeader;
  PurchaseSettingsItemInfo? itemInfo;
  TaxesDiscountTotal? taxesDiscountTotal;
  PurchaseSettingsVariation? variation;
  PurchaseSettingsSms? sms;

  PurchaseSettings({
    this.transactionHeader,
    this.itemInfo,
    this.taxesDiscountTotal,
    this.variation,
    this.sms,
  });

  factory PurchaseSettings.fromJson(Map<String, dynamic> json) =>
      PurchaseSettings(
        transactionHeader: json["transaction_header"] == null
            ? null
            : TransactionHeader.fromJson(json["transaction_header"]),
        itemInfo: json["item_info"] == null
            ? null
            : PurchaseSettingsItemInfo.fromJson(json["item_info"]),
        taxesDiscountTotal: json["taxes_discount_total"] == null
            ? null
            : TaxesDiscountTotal.fromJson(json["taxes_discount_total"]),
        variation: json["variation"] == null
            ? null
            : PurchaseSettingsVariation.fromJson(json["variation"]),
        sms: json["sms"] == null
            ? null
            : PurchaseSettingsSms.fromJson(json["sms"]),
      );

  Map<String, dynamic> toJson() => {
        "transaction_header": transactionHeader?.toJson(),
        "item_info": itemInfo?.toJson(),
        "taxes_discount_total": taxesDiscountTotal?.toJson(),
        "variation": variation?.toJson(),
        "sms": sms?.toJson(),
      };
}

class PurchaseSettingsItemInfo {
  bool? salePrice;
  bool? wholesalePrice;
  bool? dealerPrice;
  bool? unit;
  bool? serialNo;
  bool? freeQuantity;
  bool? discount;
  bool? tax;

  PurchaseSettingsItemInfo({
    this.salePrice,
    this.wholesalePrice,
    this.dealerPrice,
    this.unit,
    this.serialNo,
    this.freeQuantity,
    this.discount,
    this.tax,
  });

  factory PurchaseSettingsItemInfo.fromJson(Map<String, dynamic> json) =>
      PurchaseSettingsItemInfo(
        salePrice: json["sale_price"],
        wholesalePrice: json["wholesale_price"],
        dealerPrice: json["dealer_price"],
        unit: json["unit"],
        serialNo: json["serial_no"],
        freeQuantity: json["free_quantity"],
        discount: json["discount"],
        tax: json["tax"],
      );

  Map<String, dynamic> toJson() => {
        "sale_price": salePrice,
        "wholesale_price": wholesalePrice,
        "dealer_price": dealerPrice,
        "unit": unit,
        "serial_no": serialNo,
        "free_quantity": freeQuantity,
        "discount": discount,
        "tax": tax,
      };
}

class PurchaseSettingsSms {
  bool? purchaseSms;
  bool? purchaseDueSms;

  PurchaseSettingsSms({this.purchaseSms, this.purchaseDueSms});

  factory PurchaseSettingsSms.fromJson(Map<String, dynamic> json) =>
      PurchaseSettingsSms(
        purchaseSms: json["purchase_sms"],
        purchaseDueSms: json["purchase_due_sms"],
      );

  Map<String, dynamic> toJson() => {
        "purchase_sms": purchaseSms,
        "purchase_due_sms": purchaseDueSms,
      };
}

class TaxesDiscountTotal {
  bool? discount;
  bool? vat;

  TaxesDiscountTotal({this.discount, this.vat});

  factory TaxesDiscountTotal.fromJson(Map<String, dynamic> json) =>
      TaxesDiscountTotal(
        discount: json["discount"],
        vat: json["vat"],
      );

  Map<String, dynamic> toJson() => {
        "discount": discount,
        "vat": vat,
      };
}

class TransactionHeader {
  bool? time;
  bool? salesBy;
  bool? description;
  bool? image;
  bool? dueDate;

  TransactionHeader({
    this.time,
    this.salesBy,
    this.description,
    this.image,
    this.dueDate,
  });

  factory TransactionHeader.fromJson(Map<String, dynamic> json) =>
      TransactionHeader(
        time: json["time"],
        salesBy: json["sales_by"],
        description: json["description"],
        image: json["image"],
        dueDate: json["due_date"],
      );

  Map<String, dynamic> toJson() => {
        "time": time,
        "sales_by": salesBy,
        "description": description,
        "image": image,
        "due_date": dueDate,
      };
}

class PurchaseSettingsVariation {
  bool? size;
  bool? color;
  bool? weight;
  bool? type;
  bool? capacity;

  PurchaseSettingsVariation({
    this.size,
    this.color,
    this.weight,
    this.type,
    this.capacity,
  });

  factory PurchaseSettingsVariation.fromJson(Map<String, dynamic> json) =>
      PurchaseSettingsVariation(
        size: json["size"],
        color: json["color"],
        weight: json["weight"],
        type: json["type"],
        capacity: json["capacity"],
      );

  Map<String, dynamic> toJson() => {
        "size": size,
        "color": color,
        "weight": weight,
        "type": type,
        "capacity": capacity,
      };
}

class SaleSettings {
  TransactionHeader? transactionHeader;
  TaxesDiscountTotal? taxesDiscountTotal;
  PurchaseSettingsItemInfo? itemInfo;
  Loan? loan;
  PurchaseSettingsVariation? variation;
  SaleSettingsSms? sms;

  SaleSettings({
    this.transactionHeader,
    this.taxesDiscountTotal,
    this.itemInfo,
    this.loan,
    this.variation,
    this.sms,
  });

  factory SaleSettings.fromJson(Map<String, dynamic> json) => SaleSettings(
        transactionHeader: json["transaction_header"] == null
            ? null
            : TransactionHeader.fromJson(json["transaction_header"]),
        taxesDiscountTotal: json["taxes_discount_total"] == null
            ? null
            : TaxesDiscountTotal.fromJson(json["taxes_discount_total"]),
        itemInfo: json["item_info"] == null
            ? null
            : PurchaseSettingsItemInfo.fromJson(json["item_info"]),
        loan: json["loan"] == null ? null : Loan.fromJson(json["loan"]),
        variation: json["variation"] == null
            ? null
            : PurchaseSettingsVariation.fromJson(json["variation"]),
        sms: json["sms"] == null ? null : SaleSettingsSms.fromJson(json["sms"]),
      );

  Map<String, dynamic> toJson() => {
        "transaction_header": transactionHeader?.toJson(),
        "taxes_discount_total": taxesDiscountTotal?.toJson(),
        "item_info": itemInfo?.toJson(),
        "loan": loan?.toJson(),
        "variation": variation?.toJson(),
        "sms": sms?.toJson(),
      };
}

class Loan {
  bool? interest;
  bool? numberOfInstallment;
  bool? amountOfInstallment;
  bool? collect;
  bool? installmentStartDate;

  Loan({
    this.interest,
    this.numberOfInstallment,
    this.amountOfInstallment,
    this.collect,
    this.installmentStartDate,
  });

  factory Loan.fromJson(Map<String, dynamic> json) => Loan(
        interest: json["interest"],
        numberOfInstallment: json["Number_of_installment"],
        amountOfInstallment: json["amount_of_installment"],
        collect: json["collect"],
        installmentStartDate: json["installment_start_date"],
      );

  Map<String, dynamic> toJson() => {
        "interest": interest,
        "Number_of_installment": numberOfInstallment,
        "amount_of_installment": amountOfInstallment,
        "collect": collect,
        "installment_start_date": installmentStartDate,
      };
}

class SaleSettingsSms {
  bool? saleSms;
  bool? saleDueSms;
  bool? saleLoanSms;

  SaleSettingsSms({
    this.saleSms,
    this.saleDueSms,
    this.saleLoanSms,
  });

  factory SaleSettingsSms.fromJson(Map<String, dynamic> json) =>
      SaleSettingsSms(
        saleSms: json["sale_sms"],
        saleDueSms: json["sale_due_sms"],
        saleLoanSms: json["sale_loan_sms"],
      );

  Map<String, dynamic> toJson() => {
        "sale_sms": saleSms,
        "sale_due_sms": saleDueSms,
        "sale_loan_sms": saleLoanSms,
      };
}

class SmsSettings {
  UseSmsSystems? useSmsSystems;
  Menu? menu;
  InputContent? inputContent;

  SmsSettings({this.useSmsSystems, this.menu, this.inputContent});

  factory SmsSettings.fromJson(Map<String, dynamic> json) => SmsSettings(
        useSmsSystems: json["use_sms_systems"] == null
            ? null
            : UseSmsSystems.fromJson(json["use_sms_systems"]),
        menu: json["menu"] == null ? null : Menu.fromJson(json["menu"]),
        inputContent: json["input_content"] == null
            ? null
            : InputContent.fromJson(json["input_content"]),
      );

  Map<String, dynamic> toJson() => {
        "use_sms_systems": useSmsSystems?.toJson(),
        "menu": menu?.toJson(),
        "input_content": inputContent?.toJson(),
      };
}

class InputContent {
  bool? selectSenderId;
  bool? selectSmsType;
  bool? enterSmsContent;
  bool? insertSmsTemplate;
  bool? scheduleSms;

  InputContent({
    this.selectSenderId,
    this.selectSmsType,
    this.enterSmsContent,
    this.insertSmsTemplate,
    this.scheduleSms,
  });

  factory InputContent.fromJson(Map<String, dynamic> json) => InputContent(
        selectSenderId: json["select_sender_id"],
        selectSmsType: json["select_sms_type"],
        enterSmsContent: json["enter_sms_content"],
        insertSmsTemplate: json["insert_sms_template"],
        scheduleSms: json["schedule_sms"],
      );

  Map<String, dynamic> toJson() => {
        "select_sender_id": selectSenderId,
        "select_sms_type": selectSmsType,
        "enter_sms_content": enterSmsContent,
        "insert_sms_template": insertSmsTemplate,
        "schedule_sms": scheduleSms,
      };
}

class Menu {
  bool? sendSms;
  bool? group;
  bool? schedule;
  bool? smsCamping;
  bool? template;
  bool? report;

  Menu({
    this.sendSms,
    this.group,
    this.schedule,
    this.smsCamping,
    this.template,
    this.report,
  });

  factory Menu.fromJson(Map<String, dynamic> json) => Menu(
        sendSms: json["send_sms"],
        group: json["group"],
        schedule: json["schedule"],
        smsCamping: json["sms_camping"],
        template: json["template"],
        report: json["report"],
      );

  Map<String, dynamic> toJson() => {
        "send_sms": sendSms,
        "group": group,
        "schedule": schedule,
        "sms_camping": smsCamping,
        "template": template,
        "report": report,
      };
}

class UseSmsSystems {
  bool? posSystem;
  bool? personalUse;
  bool? otherBusiness;

  UseSmsSystems({this.posSystem, this.personalUse, this.otherBusiness});

  factory UseSmsSystems.fromJson(Map<String, dynamic> json) => UseSmsSystems(
        posSystem: json["pos_system"],
        personalUse: json["personal_use"],
        otherBusiness: json["other_business"],
      );

  Map<String, dynamic> toJson() => {
        "pos_system": posSystem,
        "personal_use": personalUse,
        "other_business": otherBusiness,
      };
}

class Message {
  String? message;
  String? alertType;

  Message({this.message, this.alertType});

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        message: json["message"],
        alertType: json["alert-type"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "alert-type": alertType,
      };
}
