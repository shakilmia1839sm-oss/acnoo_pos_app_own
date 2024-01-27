import 'dart:convert';

class BusinessSettingsModel {
  bool success;
  Message message;
  Data data;

  BusinessSettingsModel({
    required this.success,
    required this.message,
    required this.data,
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
        message: Message.fromJson(json["message"]),
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message.toJson(),
        "data": data.toJson(),
      };
}

class Data {
  int id;
  int businessId;
  String key;
  BaseSettings baseSettings;
  DateTime createdAt;
  DateTime updatedAt;

  Data({
    required this.id,
    required this.businessId,
    required this.key,
    required this.baseSettings,
    required this.createdAt,
    required this.updatedAt,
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
        baseSettings: BaseSettings.fromJson(json["value"]),
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "key": key,
        "value": baseSettings.toJson(),
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
      };
}

class BaseSettings {
  Product product;
  SaleSettings saleSettings;
  PurchaseSettings purchaseSettings;
  PartySettings partySettings;
  InvoicePrintSettings invoicePrintSettings;
  SmsSettings smsSettings;
  OnlineStoreSettings onlineStoreSettings;

  BaseSettings({
    required this.product,
    required this.saleSettings,
    required this.purchaseSettings,
    required this.partySettings,
    required this.invoicePrintSettings,
    required this.smsSettings,
    required this.onlineStoreSettings,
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
        product: Product.fromJson(json["product"]),
        saleSettings: SaleSettings.fromJson(json["sale_settings"]),
        purchaseSettings: PurchaseSettings.fromJson(json["purchase_settings"]),
        partySettings: PartySettings.fromJson(json["party_settings"]),
        invoicePrintSettings:
            InvoicePrintSettings.fromJson(json["invoice_print_settings"]),
        smsSettings: SmsSettings.fromJson(json["sms_settings"]),
        onlineStoreSettings:
            OnlineStoreSettings.fromJson(json["online_store_settings"]),
      );

  Map<String, dynamic> toJson() => {
        "product": product.toJson(),
        "sale_settings": saleSettings.toJson(),
        "purchase_settings": purchaseSettings.toJson(),
        "party_settings": partySettings.toJson(),
        "invoice_print_settings": invoicePrintSettings.toJson(),
        "sms_settings": smsSettings.toJson(),
        "online_store_settings": onlineStoreSettings.toJson(),
      };
}

class InvoicePrintSettings {
  PrinterSettings printerSettings;
  CompanyInfo companyInfo;
  PrintTaxes printTaxes;
  Action action;

  InvoicePrintSettings({
    required this.printerSettings,
    required this.companyInfo,
    required this.printTaxes,
    required this.action,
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
        printerSettings: PrinterSettings.fromJson(json["printer_settings"]),
        companyInfo: CompanyInfo.fromJson(json["company_info"]),
        printTaxes: PrintTaxes.fromJson(json["print_taxes"]),
        action: Action.fromJson(json["action"]),
      );

  Map<String, dynamic> toJson() => {
        "printer_settings": printerSettings.toJson(),
        "company_info": companyInfo.toJson(),
        "print_taxes": printTaxes.toJson(),
        "action": action.toJson(),
      };
}

class Action {
  bool print;
  bool posPrint;
  bool share;

  Action({
    required this.print,
    required this.posPrint,
    required this.share,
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
  bool logo;
  String nameTextSize;
  bool mobile;
  bool email;
  bool address;

  CompanyInfo({
    required this.logo,
    required this.nameTextSize,
    required this.mobile,
    required this.email,
    required this.address,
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
  bool slNo;
  bool productDetails;
  bool totalItemQuantity;
  bool unitAmount;
  bool totalAmount;
  bool discount;
  bool vat;
  bool receivedAmount;
  bool dueAmount;

  PrintTaxes({
    required this.slNo,
    required this.productDetails,
    required this.totalItemQuantity,
    required this.unitAmount,
    required this.totalAmount,
    required this.discount,
    required this.vat,
    required this.receivedAmount,
    required this.dueAmount,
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
  String printTextSize;
  String pageSize;

  PrinterSettings({
    required this.printTextSize,
    required this.pageSize,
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
  bool acceptOnlineOrders;
  bool deliveryCharges;
  bool tax;
  bool itemDiscount;
  bool inStock;

  OnlineStoreSettings({
    required this.acceptOnlineOrders,
    required this.deliveryCharges,
    required this.tax,
    required this.itemDiscount,
    required this.inStock,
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
  PartySection partySection;
  Balance balance;
  Address address;
  Address reference;

  PartySettings({
    required this.partySection,
    required this.balance,
    required this.address,
    required this.reference,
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
        partySection: PartySection.fromJson(json["party_section"]),
        balance: Balance.fromJson(json["balance"]),
        address: Address.fromJson(json["address"]),
        reference: Address.fromJson(json["reference"]),
      );

  Map<String, dynamic> toJson() => {
        "party_section": partySection.toJson(),
        "balance": balance.toJson(),
        "address": address.toJson(),
        "reference": reference.toJson(),
      };
}

class Address {
  bool address;
  bool email;
  bool nidPassport;

  Address({
    required this.address,
    required this.email,
    required this.nidPassport,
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
  bool creditLimit;
  bool date;

  Balance({
    required this.creditLimit,
    required this.date,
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
  bool phoneNumber;
  bool email;

  PartySection({
    required this.phoneNumber,
    required this.email,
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
  ItemInfo itemInfo;
  Price price;
  TaxesDiscount taxesDiscount;
  Variation variation;
  ItemStock itemStock;
  BulkProduct bulkProduct;
  Application application;
  InvoicePrefix invoicePrefix;

  Product({
    required this.itemInfo,
    required this.price,
    required this.taxesDiscount,
    required this.variation,
    required this.itemStock,
    required this.bulkProduct,
    required this.application,
    required this.invoicePrefix,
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
        itemInfo: ItemInfo.fromJson(json["item_info"]),
        price: Price.fromJson(json["price"]),
        taxesDiscount: TaxesDiscount.fromJson(json["taxes_discount"]),
        variation: Variation.fromJson(json["variation"]),
        itemStock: ItemStock.fromJson(json["item_stock"]),
        bulkProduct: BulkProduct.fromJson(json["bulk_product"]),
        application: Application.fromJson(json["application"]),
        invoicePrefix: InvoicePrefix.fromJson(json["invoice_prefix"]),
      );

  Map<String, dynamic> toJson() => {
        "item_info": itemInfo.toJson(),
        "price": price.toJson(),
        "taxes_discount": taxesDiscount.toJson(),
        "variation": variation.toJson(),
        "item_stock": itemStock.toJson(),
        "bulk_product": bulkProduct.toJson(),
        "application": application.toJson(),
        "invoice_prefix": invoicePrefix.toJson(),
      };
}

class Application {
  bool onlineSale;
  bool backup;
  bool tinNumber;

  Application({
    required this.onlineSale,
    required this.backup,
    required this.tinNumber,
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
  bool downloadForm;
  bool uploadForm;

  BulkProduct({
    required this.downloadForm,
    required this.uploadForm,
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
  bool saleInvoicePrefix;
  bool purchaseInvoicePrefix;

  InvoicePrefix({
    required this.saleInvoicePrefix,
    required this.purchaseInvoicePrefix,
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
  bool warehouse;
  bool skuCode;
  bool brand;
  bool model;
  bool shippingServiceCharge;
  bool image;
  bool warranty;
  bool description;
  bool barcodeScanning;

  ItemInfo({
    required this.warehouse,
    required this.skuCode,
    required this.brand,
    required this.model,
    required this.shippingServiceCharge,
    required this.image,
    required this.warranty,
    required this.description,
    required this.barcodeScanning,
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
  bool unit;
  bool serialNo;
  bool freeQuantity;
  bool lowQuantity;
  bool expireDate;
  bool manufacturer;
  bool manufacturerDate;

  ItemStock({
    required this.unit,
    required this.serialNo,
    required this.freeQuantity,
    required this.lowQuantity,
    required this.expireDate,
    required this.manufacturer,
    required this.manufacturerDate,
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
  bool wholesalePrice;
  bool dealerPrice;
  bool productDiscount;

  Price({
    required this.wholesalePrice,
    required this.dealerPrice,
    required this.productDiscount,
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
  bool vatInvoice;
  bool purchasePriceTax;
  bool salePriceTax;

  TaxesDiscount({
    required this.vatInvoice,
    required this.purchasePriceTax,
    required this.salePriceTax,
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
  bool variationMenu;
  bool size;
  bool color;
  bool weight;
  bool type;
  bool capacity;

  Variation({
    required this.variationMenu,
    required this.size,
    required this.color,
    required this.weight,
    required this.type,
    required this.capacity,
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
  TransactionHeader transactionHeader;
  TaxesDiscountTotal taxesDiscountTotal;
  PurchaseSettingsSms sms;

  PurchaseSettings({
    required this.transactionHeader,
    required this.taxesDiscountTotal,
    required this.sms,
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
        transactionHeader:
            TransactionHeader.fromJson(json["transaction_header"]),
        taxesDiscountTotal:
            TaxesDiscountTotal.fromJson(json["taxes_discount_total"]),
        sms: PurchaseSettingsSms.fromJson(json["sms"]),
      );

  Map<String, dynamic> toJson() => {
        "transaction_header": transactionHeader.toJson(),
        "taxes_discount_total": taxesDiscountTotal.toJson(),
        "sms": sms.toJson(),
      };
}

class PurchaseSettingsSms {
  bool purchaseSms;
  bool purchaseDueSms;

  PurchaseSettingsSms({
    required this.purchaseSms,
    required this.purchaseDueSms,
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
  bool discount;
  bool tax;

  TaxesDiscountTotal({
    required this.discount,
    required this.tax,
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
  bool time;
  bool salesBy;
  bool description;
  bool image;
  bool dueDate;

  TransactionHeader({
    required this.time,
    required this.salesBy,
    required this.description,
    required this.image,
    required this.dueDate,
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
  TransactionHeader transactionHeader;
  TaxesDiscountTotal taxesDiscountTotal;
  Loan loan;
  SaleSettingsSms sms;

  SaleSettings({
    required this.transactionHeader,
    required this.taxesDiscountTotal,
    required this.loan,
    required this.sms,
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
        transactionHeader:
            TransactionHeader.fromJson(json["transaction_header"]),
        taxesDiscountTotal:
            TaxesDiscountTotal.fromJson(json["taxes_discount_total"]),
        loan: Loan.fromJson(json["loan"]),
        sms: SaleSettingsSms.fromJson(json["sms"]),
      );

  Map<String, dynamic> toJson() => {
        "transaction_header": transactionHeader.toJson(),
        "taxes_discount_total": taxesDiscountTotal.toJson(),
        "loan": loan.toJson(),
        "sms": sms.toJson(),
      };
}

class Loan {
  bool interest;
  bool numberOfInstallment;
  bool amountOfInstallment;
  bool collect;
  bool installmentStartDate;

  Loan({
    required this.interest,
    required this.numberOfInstallment,
    required this.amountOfInstallment,
    required this.collect,
    required this.installmentStartDate,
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
  bool saleSms;
  bool saleDueSms;
  bool saleLoanSms;

  SaleSettingsSms({
    required this.saleSms,
    required this.saleDueSms,
    required this.saleLoanSms,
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
  UseSmsSystems useSmsSystems;
  Menu menu;
  InputContent inputContent;

  SmsSettings({
    required this.useSmsSystems,
    required this.menu,
    required this.inputContent,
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
        useSmsSystems: UseSmsSystems.fromJson(json["use_sms_systems"]),
        menu: Menu.fromJson(json["menu"]),
        inputContent: InputContent.fromJson(json["input_content"]),
      );

  Map<String, dynamic> toJson() => {
        "use_sms_systems": useSmsSystems.toJson(),
        "menu": menu.toJson(),
        "input_content": inputContent.toJson(),
      };
}

class InputContent {
  bool selectSenderId;
  bool selectSmsType;
  bool enterSmsContent;
  bool insertSmsTemplate;
  bool scheduleSms;

  InputContent({
    required this.selectSenderId,
    required this.selectSmsType,
    required this.enterSmsContent,
    required this.insertSmsTemplate,
    required this.scheduleSms,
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
  bool sendSms;
  bool group;
  bool schedule;
  bool smsCamping;
  bool template;
  bool report;

  Menu({
    required this.sendSms,
    required this.group,
    required this.schedule,
    required this.smsCamping,
    required this.template,
    required this.report,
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
  bool posSystem;
  bool personalUse;
  bool otherBusiness;

  UseSmsSystems({
    required this.posSystem,
    required this.personalUse,
    required this.otherBusiness,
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
  String message;
  String alertType;

  Message({
    required this.message,
    required this.alertType,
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
