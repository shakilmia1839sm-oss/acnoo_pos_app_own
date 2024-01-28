import 'dart:convert';

class BusinessSettingsModel {
  bool? success;
  Message? message;
  Data? data;

  BusinessSettingsModel({
    this.success,
    this.message,
    this.data,
  });

  BusinessSettingsModel copyWith({
    bool? success,
    Message? message,
    Data? data,
  }) =>
      BusinessSettingsModel(
        success: success ?? this.success,
        message: message ?? this.message,
        data: data ?? this.data,
      );

  factory BusinessSettingsModel.fromRawJson(String str) =>
      BusinessSettingsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

  Data copyWith({
    int? id,
    int? businessId,
    String? key,
    BaseSettings? value,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      Data(
        id: id ?? this.id,
        businessId: businessId ?? this.businessId,
        key: key ?? this.key,
        baseSettings: value ?? this.baseSettings,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
  SaleSettings? saleSettings;
  PurchaseSettings? purchaseSettings;
  PartySettings? partySettings;
  InvoicePrintSettings? invoicePrintSettings;
  SmsSettings? smsSettings;
  OnlineStoreSettings? onlineStoreSettings;

  BaseSettings({
    this.product,
    this.saleSettings,
    this.purchaseSettings,
    this.partySettings,
    this.invoicePrintSettings,
    this.smsSettings,
    this.onlineStoreSettings,
  });

  BaseSettings copyWith({
    Product? product,
    SaleSettings? saleSettings,
    PurchaseSettings? purchaseSettings,
    PartySettings? partySettings,
    InvoicePrintSettings? invoicePrintSettings,
    SmsSettings? smsSettings,
    OnlineStoreSettings? onlineStoreSettings,
  }) =>
      BaseSettings(
        product: product ?? this.product,
        saleSettings: saleSettings ?? this.saleSettings,
        purchaseSettings: purchaseSettings ?? this.purchaseSettings,
        partySettings: partySettings ?? this.partySettings,
        invoicePrintSettings: invoicePrintSettings ?? this.invoicePrintSettings,
        smsSettings: smsSettings ?? this.smsSettings,
        onlineStoreSettings: onlineStoreSettings ?? this.onlineStoreSettings,
      );

  factory BaseSettings.fromRawJson(String str) =>
      BaseSettings.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BaseSettings.fromJson(Map<String, dynamic> json) => BaseSettings(
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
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
  CompanyInfo? companyInfo;
  PrintTaxes? printTaxes;
  Action? action;

  InvoicePrintSettings({
    this.printerSettings,
    this.companyInfo,
    this.printTaxes,
    this.action,
  });

  InvoicePrintSettings copyWith({
    PrinterSettings? printerSettings,
    CompanyInfo? companyInfo,
    PrintTaxes? printTaxes,
    Action? action,
  }) =>
      InvoicePrintSettings(
        printerSettings: printerSettings ?? this.printerSettings,
        companyInfo: companyInfo ?? this.companyInfo,
        printTaxes: printTaxes ?? this.printTaxes,
        action: action ?? this.action,
      );

  factory InvoicePrintSettings.fromRawJson(String str) =>
      InvoicePrintSettings.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory InvoicePrintSettings.fromJson(Map<String, dynamic> json) =>
      InvoicePrintSettings(
        printerSettings: json["printer_settings"] == null
            ? null
            : PrinterSettings.fromJson(json["printer_settings"]),
        companyInfo: json["company_info"] == null
            ? null
            : CompanyInfo.fromJson(json["company_info"]),
        printTaxes: json["print_taxes"] == null
            ? null
            : PrintTaxes.fromJson(json["print_taxes"]),
        action: json["action"] == null ? null : Action.fromJson(json["action"]),
      );

  Map<String, dynamic> toJson() => {
        "printer_settings": printerSettings?.toJson(),
        "company_info": companyInfo?.toJson(),
        "print_taxes": printTaxes?.toJson(),
        "action": action?.toJson(),
      };
}

class Action {
  bool? print;
  bool? posPrint;
  bool? share;

  Action({
    this.print,
    this.posPrint,
    this.share,
  });

  Action copyWith({
    bool? print,
    bool? posPrint,
    bool? share,
  }) =>
      Action(
        print: print ?? this.print,
        posPrint: posPrint ?? this.posPrint,
        share: share ?? this.share,
      );

  factory Action.fromRawJson(String str) => Action.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
  String? nameTextSize;
  bool? mobile;
  bool? email;
  bool? address;

  CompanyInfo({
    this.logo,
    this.nameTextSize,
    this.mobile,
    this.email,
    this.address,
  });

  CompanyInfo copyWith({
    bool? logo,
    String? nameTextSize,
    bool? mobile,
    bool? email,
    bool? address,
  }) =>
      CompanyInfo(
        logo: logo ?? this.logo,
        nameTextSize: nameTextSize ?? this.nameTextSize,
        mobile: mobile ?? this.mobile,
        email: email ?? this.email,
        address: address ?? this.address,
      );

  factory CompanyInfo.fromRawJson(String str) =>
      CompanyInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CompanyInfo.fromJson(Map<String, dynamic> json) => CompanyInfo(
        logo: json["logo"],
        nameTextSize: json["name_text_size"],
        mobile: json["mobile"],
        email: json["email"],
        address: json["address"],
      );

  Map<String, dynamic> toJson() => {
        "logo": logo,
        "name_text_size": nameTextSize,
        "mobile": mobile,
        "email": email,
        "address": address,
      };
}

class PrintTaxes {
  bool? slNo;
  bool? productDetails;
  bool? totalItemQuantity;
  bool? unitAmount;
  bool? totalAmount;
  bool? discount;
  bool? vat;
  bool? receivedAmount;
  bool? dueAmount;

  PrintTaxes({
    this.slNo,
    this.productDetails,
    this.totalItemQuantity,
    this.unitAmount,
    this.totalAmount,
    this.discount,
    this.vat,
    this.receivedAmount,
    this.dueAmount,
  });

  PrintTaxes copyWith({
    bool? slNo,
    bool? productDetails,
    bool? totalItemQuantity,
    bool? unitAmount,
    bool? totalAmount,
    bool? discount,
    bool? vat,
    bool? receivedAmount,
    bool? dueAmount,
  }) =>
      PrintTaxes(
        slNo: slNo ?? this.slNo,
        productDetails: productDetails ?? this.productDetails,
        totalItemQuantity: totalItemQuantity ?? this.totalItemQuantity,
        unitAmount: unitAmount ?? this.unitAmount,
        totalAmount: totalAmount ?? this.totalAmount,
        discount: discount ?? this.discount,
        vat: vat ?? this.vat,
        receivedAmount: receivedAmount ?? this.receivedAmount,
        dueAmount: dueAmount ?? this.dueAmount,
      );

  factory PrintTaxes.fromRawJson(String str) =>
      PrintTaxes.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PrintTaxes.fromJson(Map<String, dynamic> json) => PrintTaxes(
        slNo: json["sl_no"],
        productDetails: json["product_details"],
        totalItemQuantity: json["total_item_quantity"],
        unitAmount: json["unit_amount"],
        totalAmount: json["total_amount"],
        discount: json["discount"],
        vat: json["vat"],
        receivedAmount: json["received_amount"],
        dueAmount: json["due_amount"],
      );

  Map<String, dynamic> toJson() => {
        "sl_no": slNo,
        "product_details": productDetails,
        "total_item_quantity": totalItemQuantity,
        "unit_amount": unitAmount,
        "total_amount": totalAmount,
        "discount": discount,
        "vat": vat,
        "received_amount": receivedAmount,
        "due_amount": dueAmount,
      };
}

class PrinterSettings {
  String? printTextSize;
  String? pageSize;

  PrinterSettings({
    this.printTextSize,
    this.pageSize,
  });

  PrinterSettings copyWith({
    String? printTextSize,
    String? pageSize,
  }) =>
      PrinterSettings(
        printTextSize: printTextSize ?? this.printTextSize,
        pageSize: pageSize ?? this.pageSize,
      );

  factory PrinterSettings.fromRawJson(String str) =>
      PrinterSettings.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PrinterSettings.fromJson(Map<String, dynamic> json) =>
      PrinterSettings(
        printTextSize: json["print_text_size"],
        pageSize: json["page_size"],
      );

  Map<String, dynamic> toJson() => {
        "print_text_size": printTextSize,
        "page_size": pageSize,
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

  OnlineStoreSettings copyWith({
    bool? acceptOnlineOrders,
    bool? deliveryCharges,
    bool? tax,
    bool? itemDiscount,
    bool? inStock,
  }) =>
      OnlineStoreSettings(
        acceptOnlineOrders: acceptOnlineOrders ?? this.acceptOnlineOrders,
        deliveryCharges: deliveryCharges ?? this.deliveryCharges,
        tax: tax ?? this.tax,
        itemDiscount: itemDiscount ?? this.itemDiscount,
        inStock: inStock ?? this.inStock,
      );

  factory OnlineStoreSettings.fromRawJson(String str) =>
      OnlineStoreSettings.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
  PartySection? partySection;
  Balance? balance;
  Address? address;
  Address? reference;

  PartySettings({
    this.partySection,
    this.balance,
    this.address,
    this.reference,
  });

  PartySettings copyWith({
    PartySection? partySection,
    Balance? balance,
    Address? address,
    Address? reference,
  }) =>
      PartySettings(
        partySection: partySection ?? this.partySection,
        balance: balance ?? this.balance,
        address: address ?? this.address,
        reference: reference ?? this.reference,
      );

  factory PartySettings.fromRawJson(String str) =>
      PartySettings.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PartySettings.fromJson(Map<String, dynamic> json) => PartySettings(
        partySection: json["party_section"] == null
            ? null
            : PartySection.fromJson(json["party_section"]),
        balance:
            json["balance"] == null ? null : Balance.fromJson(json["balance"]),
        address:
            json["address"] == null ? null : Address.fromJson(json["address"]),
        reference: json["reference"] == null
            ? null
            : Address.fromJson(json["reference"]),
      );

  Map<String, dynamic> toJson() => {
        "party_section": partySection?.toJson(),
        "balance": balance?.toJson(),
        "address": address?.toJson(),
        "reference": reference?.toJson(),
      };
}

class Address {
  bool? address;
  bool? email;
  bool? nidPassport;

  Address({
    this.address,
    this.email,
    this.nidPassport,
  });

  Address copyWith({
    bool? address,
    bool? email,
    bool? nidPassport,
  }) =>
      Address(
        address: address ?? this.address,
        email: email ?? this.email,
        nidPassport: nidPassport ?? this.nidPassport,
      );

  factory Address.fromRawJson(String str) => Address.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

  Balance({
    this.creditLimit,
    this.date,
  });

  Balance copyWith({
    bool? creditLimit,
    bool? date,
  }) =>
      Balance(
        creditLimit: creditLimit ?? this.creditLimit,
        date: date ?? this.date,
      );

  factory Balance.fromRawJson(String str) => Balance.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Balance.fromJson(Map<String, dynamic> json) => Balance(
        creditLimit: json["credit_limit"],
        date: json["date"],
      );

  Map<String, dynamic> toJson() => {
        "credit_limit": creditLimit,
        "date": date,
      };
}

class PartySection {
  bool? phoneNumber;
  bool? email;

  PartySection({
    this.phoneNumber,
    this.email,
  });

  PartySection copyWith({
    bool? phoneNumber,
    bool? email,
  }) =>
      PartySection(
        phoneNumber: phoneNumber ?? this.phoneNumber,
        email: email ?? this.email,
      );

  factory PartySection.fromRawJson(String str) =>
      PartySection.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PartySection.fromJson(Map<String, dynamic> json) => PartySection(
        phoneNumber: json["phone_number"],
        email: json["Email"],
      );

  Map<String, dynamic> toJson() => {
        "phone_number": phoneNumber,
        "Email": email,
      };
}

class Product {
  ItemInfo? itemInfo;
  Price? price;
  TaxesDiscount? taxesDiscount;
  Variation? variation;
  ItemStock? itemStock;
  BulkProduct? bulkProduct;
  Application? application;
  InvoicePrefix? invoicePrefix;

  Product({
    this.itemInfo,
    this.price,
    this.taxesDiscount,
    this.variation,
    this.itemStock,
    this.bulkProduct,
    this.application,
    this.invoicePrefix,
  });

  Product copyWith({
    ItemInfo? itemInfo,
    Price? price,
    TaxesDiscount? taxesDiscount,
    Variation? variation,
    ItemStock? itemStock,
    BulkProduct? bulkProduct,
    Application? application,
    InvoicePrefix? invoicePrefix,
  }) =>
      Product(
        itemInfo: itemInfo ?? this.itemInfo,
        price: price ?? this.price,
        taxesDiscount: taxesDiscount ?? this.taxesDiscount,
        variation: variation ?? this.variation,
        itemStock: itemStock ?? this.itemStock,
        bulkProduct: bulkProduct ?? this.bulkProduct,
        application: application ?? this.application,
        invoicePrefix: invoicePrefix ?? this.invoicePrefix,
      );

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        itemInfo: json["item_info"] == null
            ? null
            : ItemInfo.fromJson(json["item_info"]),
        price: json["price"] == null ? null : Price.fromJson(json["price"]),
        taxesDiscount: json["taxes_discount"] == null
            ? null
            : TaxesDiscount.fromJson(json["taxes_discount"]),
        variation: json["variation"] == null
            ? null
            : Variation.fromJson(json["variation"]),
        itemStock: json["item_stock"] == null
            ? null
            : ItemStock.fromJson(json["item_stock"]),
        bulkProduct: json["bulk_product"] == null
            ? null
            : BulkProduct.fromJson(json["bulk_product"]),
        application: json["application"] == null
            ? null
            : Application.fromJson(json["application"]),
        invoicePrefix: json["invoice_prefix"] == null
            ? null
            : InvoicePrefix.fromJson(json["invoice_prefix"]),
      );

  Map<String, dynamic> toJson() => {
        "item_info": itemInfo?.toJson(),
        "price": price?.toJson(),
        "taxes_discount": taxesDiscount?.toJson(),
        "variation": variation?.toJson(),
        "item_stock": itemStock?.toJson(),
        "bulk_product": bulkProduct?.toJson(),
        "application": application?.toJson(),
        "invoice_prefix": invoicePrefix?.toJson(),
      };
}

class Application {
  bool? onlineSale;
  bool? backup;
  bool? tinNumber;

  Application({
    this.onlineSale,
    this.backup,
    this.tinNumber,
  });

  Application copyWith({
    bool? onlineSale,
    bool? backup,
    bool? tinNumber,
  }) =>
      Application(
        onlineSale: onlineSale ?? this.onlineSale,
        backup: backup ?? this.backup,
        tinNumber: tinNumber ?? this.tinNumber,
      );

  factory Application.fromRawJson(String str) =>
      Application.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Application.fromJson(Map<String, dynamic> json) => Application(
        onlineSale: json["online_sale"],
        backup: json["backup"],
        tinNumber: json["tin_number"],
      );

  Map<String, dynamic> toJson() => {
        "online_sale": onlineSale,
        "backup": backup,
        "tin_number": tinNumber,
      };
}

class BulkProduct {
  bool? downloadForm;
  bool? uploadForm;

  BulkProduct({
    this.downloadForm,
    this.uploadForm,
  });

  BulkProduct copyWith({
    bool? downloadForm,
    bool? uploadForm,
  }) =>
      BulkProduct(
        downloadForm: downloadForm ?? this.downloadForm,
        uploadForm: uploadForm ?? this.uploadForm,
      );

  factory BulkProduct.fromRawJson(String str) =>
      BulkProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BulkProduct.fromJson(Map<String, dynamic> json) => BulkProduct(
        downloadForm: json["download_form"],
        uploadForm: json["upload_form"],
      );

  Map<String, dynamic> toJson() => {
        "download_form": downloadForm,
        "upload_form": uploadForm,
      };
}

class InvoicePrefix {
  bool? saleInvoicePrefix;
  bool? purchaseInvoicePrefix;

  InvoicePrefix({
    this.saleInvoicePrefix,
    this.purchaseInvoicePrefix,
  });

  InvoicePrefix copyWith({
    bool? saleInvoicePrefix,
    bool? purchaseInvoicePrefix,
  }) =>
      InvoicePrefix(
        saleInvoicePrefix: saleInvoicePrefix ?? this.saleInvoicePrefix,
        purchaseInvoicePrefix:
            purchaseInvoicePrefix ?? this.purchaseInvoicePrefix,
      );

  factory InvoicePrefix.fromRawJson(String str) =>
      InvoicePrefix.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory InvoicePrefix.fromJson(Map<String, dynamic> json) => InvoicePrefix(
        saleInvoicePrefix: json["sale_invoice_prefix"],
        purchaseInvoicePrefix: json["purchase_invoice_prefix"],
      );

  Map<String, dynamic> toJson() => {
        "sale_invoice_prefix": saleInvoicePrefix,
        "purchase_invoice_prefix": purchaseInvoicePrefix,
      };
}

class ItemInfo {
  bool? warehouse;
  bool? skuCode;
  bool? brand;
  bool? model;
  bool? shippingServiceCharge;
  bool? image;
  bool? warranty;
  bool? description;
  bool? barcodeScanning;

  ItemInfo({
    this.warehouse,
    this.skuCode,
    this.brand,
    this.model,
    this.shippingServiceCharge,
    this.image,
    this.warranty,
    this.description,
    this.barcodeScanning,
  });

  ItemInfo copyWith({
    bool? warehouse,
    bool? skuCode,
    bool? brand,
    bool? model,
    bool? shippingServiceCharge,
    bool? image,
    bool? warranty,
    bool? description,
    bool? barcodeScanning,
  }) =>
      ItemInfo(
        warehouse: warehouse ?? this.warehouse,
        skuCode: skuCode ?? this.skuCode,
        brand: brand ?? this.brand,
        model: model ?? this.model,
        shippingServiceCharge:
            shippingServiceCharge ?? this.shippingServiceCharge,
        image: image ?? this.image,
        warranty: warranty ?? this.warranty,
        description: description ?? this.description,
        barcodeScanning: barcodeScanning ?? this.barcodeScanning,
      );

  factory ItemInfo.fromRawJson(String str) =>
      ItemInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ItemInfo.fromJson(Map<String, dynamic> json) => ItemInfo(
        warehouse: json["warehouse"],
        skuCode: json["sku_code"],
        brand: json["brand"],
        model: json["model"],
        shippingServiceCharge: json["shipping_service_charge"],
        image: json["image"],
        warranty: json["warranty"],
        description: json["description"],
        barcodeScanning: json["barcode_scanning"],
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
        "barcode_scanning": barcodeScanning,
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

  ItemStock copyWith({
    bool? unit,
    bool? serialNo,
    bool? freeQuantity,
    bool? lowQuantity,
    bool? expireDate,
    bool? manufacturer,
    bool? manufacturerDate,
  }) =>
      ItemStock(
        unit: unit ?? this.unit,
        serialNo: serialNo ?? this.serialNo,
        freeQuantity: freeQuantity ?? this.freeQuantity,
        lowQuantity: lowQuantity ?? this.lowQuantity,
        expireDate: expireDate ?? this.expireDate,
        manufacturer: manufacturer ?? this.manufacturer,
        manufacturerDate: manufacturerDate ?? this.manufacturerDate,
      );

  factory ItemStock.fromRawJson(String str) =>
      ItemStock.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

  Price copyWith({
    bool? wholesalePrice,
    bool? dealerPrice,
    bool? productDiscount,
  }) =>
      Price(
        wholesalePrice: wholesalePrice ?? this.wholesalePrice,
        dealerPrice: dealerPrice ?? this.dealerPrice,
        productDiscount: productDiscount ?? this.productDiscount,
      );

  factory Price.fromRawJson(String str) => Price.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

class TaxesDiscount {
  bool? vatInvoice;
  bool? purchasePriceTax;
  bool? salePriceTax;

  TaxesDiscount({
    this.vatInvoice,
    this.purchasePriceTax,
    this.salePriceTax,
  });

  TaxesDiscount copyWith({
    bool? vatInvoice,
    bool? purchasePriceTax,
    bool? salePriceTax,
  }) =>
      TaxesDiscount(
        vatInvoice: vatInvoice ?? this.vatInvoice,
        purchasePriceTax: purchasePriceTax ?? this.purchasePriceTax,
        salePriceTax: salePriceTax ?? this.salePriceTax,
      );

  factory TaxesDiscount.fromRawJson(String str) =>
      TaxesDiscount.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

class Variation {
  bool? variationMenu;
  bool? size;
  bool? color;
  bool? weight;
  bool? type;
  bool? capacity;

  Variation({
    this.variationMenu,
    this.size,
    this.color,
    this.weight,
    this.type,
    this.capacity,
  });

  Variation copyWith({
    bool? variationMenu,
    bool? size,
    bool? color,
    bool? weight,
    bool? type,
    bool? capacity,
  }) =>
      Variation(
        variationMenu: variationMenu ?? this.variationMenu,
        size: size ?? this.size,
        color: color ?? this.color,
        weight: weight ?? this.weight,
        type: type ?? this.type,
        capacity: capacity ?? this.capacity,
      );

  factory Variation.fromRawJson(String str) =>
      Variation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Variation.fromJson(Map<String, dynamic> json) => Variation(
        variationMenu: json["variation_menu"],
        size: json["size"],
        color: json["color"],
        weight: json["weight"],
        type: json["type"],
        capacity: json["capacity"],
      );

  Map<String, dynamic> toJson() => {
        "variation_menu": variationMenu,
        "size": size,
        "color": color,
        "weight": weight,
        "type": type,
        "capacity": capacity,
      };
}

class PurchaseSettings {
  TransactionHeader? transactionHeader;
  TaxesDiscountTotal? taxesDiscountTotal;
  PurchaseSettingsSms? sms;

  PurchaseSettings({
    this.transactionHeader,
    this.taxesDiscountTotal,
    this.sms,
  });

  PurchaseSettings copyWith({
    TransactionHeader? transactionHeader,
    TaxesDiscountTotal? taxesDiscountTotal,
    PurchaseSettingsSms? sms,
  }) =>
      PurchaseSettings(
        transactionHeader: transactionHeader ?? this.transactionHeader,
        taxesDiscountTotal: taxesDiscountTotal ?? this.taxesDiscountTotal,
        sms: sms ?? this.sms,
      );

  factory PurchaseSettings.fromRawJson(String str) =>
      PurchaseSettings.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PurchaseSettings.fromJson(Map<String, dynamic> json) =>
      PurchaseSettings(
        transactionHeader: json["transaction_header"] == null
            ? null
            : TransactionHeader.fromJson(json["transaction_header"]),
        taxesDiscountTotal: json["taxes_discount_total"] == null
            ? null
            : TaxesDiscountTotal.fromJson(json["taxes_discount_total"]),
        sms: json["sms"] == null
            ? null
            : PurchaseSettingsSms.fromJson(json["sms"]),
      );

  Map<String, dynamic> toJson() => {
        "transaction_header": transactionHeader?.toJson(),
        "taxes_discount_total": taxesDiscountTotal?.toJson(),
        "sms": sms?.toJson(),
      };
}

class PurchaseSettingsSms {
  bool? purchaseSms;
  bool? purchaseDueSms;

  PurchaseSettingsSms({
    this.purchaseSms,
    this.purchaseDueSms,
  });

  PurchaseSettingsSms copyWith({
    bool? purchaseSms,
    bool? purchaseDueSms,
  }) =>
      PurchaseSettingsSms(
        purchaseSms: purchaseSms ?? this.purchaseSms,
        purchaseDueSms: purchaseDueSms ?? this.purchaseDueSms,
      );

  factory PurchaseSettingsSms.fromRawJson(String str) =>
      PurchaseSettingsSms.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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
  bool? tax;

  TaxesDiscountTotal({
    this.discount,
    this.tax,
  });

  TaxesDiscountTotal copyWith({
    bool? discount,
    bool? tax,
  }) =>
      TaxesDiscountTotal(
        discount: discount ?? this.discount,
        tax: tax ?? this.tax,
      );

  factory TaxesDiscountTotal.fromRawJson(String str) =>
      TaxesDiscountTotal.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TaxesDiscountTotal.fromJson(Map<String, dynamic> json) =>
      TaxesDiscountTotal(
        discount: json["discount"],
        tax: json["tax"],
      );

  Map<String, dynamic> toJson() => {
        "discount": discount,
        "tax": tax,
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

  TransactionHeader copyWith({
    bool? time,
    bool? salesBy,
    bool? description,
    bool? image,
    bool? dueDate,
  }) =>
      TransactionHeader(
        time: time ?? this.time,
        salesBy: salesBy ?? this.salesBy,
        description: description ?? this.description,
        image: image ?? this.image,
        dueDate: dueDate ?? this.dueDate,
      );

  factory TransactionHeader.fromRawJson(String str) =>
      TransactionHeader.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

class SaleSettings {
  TransactionHeader? transactionHeader;
  TaxesDiscountTotal? taxesDiscountTotal;
  Loan? loan;
  SaleSettingsSms? sms;

  SaleSettings({
    this.transactionHeader,
    this.taxesDiscountTotal,
    this.loan,
    this.sms,
  });

  SaleSettings copyWith({
    TransactionHeader? transactionHeader,
    TaxesDiscountTotal? taxesDiscountTotal,
    Loan? loan,
    SaleSettingsSms? sms,
  }) =>
      SaleSettings(
        transactionHeader: transactionHeader ?? this.transactionHeader,
        taxesDiscountTotal: taxesDiscountTotal ?? this.taxesDiscountTotal,
        loan: loan ?? this.loan,
        sms: sms ?? this.sms,
      );

  factory SaleSettings.fromRawJson(String str) =>
      SaleSettings.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SaleSettings.fromJson(Map<String, dynamic> json) => SaleSettings(
        transactionHeader: json["transaction_header"] == null
            ? null
            : TransactionHeader.fromJson(json["transaction_header"]),
        taxesDiscountTotal: json["taxes_discount_total"] == null
            ? null
            : TaxesDiscountTotal.fromJson(json["taxes_discount_total"]),
        loan: json["loan"] == null ? null : Loan.fromJson(json["loan"]),
        sms: json["sms"] == null ? null : SaleSettingsSms.fromJson(json["sms"]),
      );

  Map<String, dynamic> toJson() => {
        "transaction_header": transactionHeader?.toJson(),
        "taxes_discount_total": taxesDiscountTotal?.toJson(),
        "loan": loan?.toJson(),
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

  Loan copyWith({
    bool? interest,
    bool? numberOfInstallment,
    bool? amountOfInstallment,
    bool? collect,
    bool? installmentStartDate,
  }) =>
      Loan(
        interest: interest ?? this.interest,
        numberOfInstallment: numberOfInstallment ?? this.numberOfInstallment,
        amountOfInstallment: amountOfInstallment ?? this.amountOfInstallment,
        collect: collect ?? this.collect,
        installmentStartDate: installmentStartDate ?? this.installmentStartDate,
      );

  factory Loan.fromRawJson(String str) => Loan.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

  SaleSettingsSms copyWith({
    bool? saleSms,
    bool? saleDueSms,
    bool? saleLoanSms,
  }) =>
      SaleSettingsSms(
        saleSms: saleSms ?? this.saleSms,
        saleDueSms: saleDueSms ?? this.saleDueSms,
        saleLoanSms: saleLoanSms ?? this.saleLoanSms,
      );

  factory SaleSettingsSms.fromRawJson(String str) =>
      SaleSettingsSms.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

  SmsSettings({
    this.useSmsSystems,
    this.menu,
    this.inputContent,
  });

  SmsSettings copyWith({
    UseSmsSystems? useSmsSystems,
    Menu? menu,
    InputContent? inputContent,
  }) =>
      SmsSettings(
        useSmsSystems: useSmsSystems ?? this.useSmsSystems,
        menu: menu ?? this.menu,
        inputContent: inputContent ?? this.inputContent,
      );

  factory SmsSettings.fromRawJson(String str) =>
      SmsSettings.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

  InputContent copyWith({
    bool? selectSenderId,
    bool? selectSmsType,
    bool? enterSmsContent,
    bool? insertSmsTemplate,
    bool? scheduleSms,
  }) =>
      InputContent(
        selectSenderId: selectSenderId ?? this.selectSenderId,
        selectSmsType: selectSmsType ?? this.selectSmsType,
        enterSmsContent: enterSmsContent ?? this.enterSmsContent,
        insertSmsTemplate: insertSmsTemplate ?? this.insertSmsTemplate,
        scheduleSms: scheduleSms ?? this.scheduleSms,
      );

  factory InputContent.fromRawJson(String str) =>
      InputContent.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

  Menu copyWith({
    bool? sendSms,
    bool? group,
    bool? schedule,
    bool? smsCamping,
    bool? template,
    bool? report,
  }) =>
      Menu(
        sendSms: sendSms ?? this.sendSms,
        group: group ?? this.group,
        schedule: schedule ?? this.schedule,
        smsCamping: smsCamping ?? this.smsCamping,
        template: template ?? this.template,
        report: report ?? this.report,
      );

  factory Menu.fromRawJson(String str) => Menu.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

  UseSmsSystems({
    this.posSystem,
    this.personalUse,
    this.otherBusiness,
  });

  UseSmsSystems copyWith({
    bool? posSystem,
    bool? personalUse,
    bool? otherBusiness,
  }) =>
      UseSmsSystems(
        posSystem: posSystem ?? this.posSystem,
        personalUse: personalUse ?? this.personalUse,
        otherBusiness: otherBusiness ?? this.otherBusiness,
      );

  factory UseSmsSystems.fromRawJson(String str) =>
      UseSmsSystems.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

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

  Message({
    this.message,
    this.alertType,
  });

  Message copyWith({
    String? message,
    String? alertType,
  }) =>
      Message(
        message: message ?? this.message,
        alertType: alertType ?? this.alertType,
      );

  factory Message.fromRawJson(String str) => Message.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        message: json["message"],
        alertType: json["alert-type"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "alert-type": alertType,
      };
}
