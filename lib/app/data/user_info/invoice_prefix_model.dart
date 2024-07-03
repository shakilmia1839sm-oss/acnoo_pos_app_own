class InvoicePrefixModel {
  bool? success;
  Message? message;
  Data? data;

  InvoicePrefixModel({
    this.success,
    this.message,
    this.data,
  });

  factory InvoicePrefixModel.fromJson(Map<String, dynamic> json) =>
      InvoicePrefixModel(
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
  String? purchasePrefix;
  String? purchaseInvoice;
  String? purchaseDuePrefix;
  String? purchaseDueInvoice;
  String? salePrefix;
  String? saleInvoice;
  String? saleDuePrefix;
  String? saleDueInvoice;
  String? loanPrefix;
  String? loanInvoice;
  String? stockTransferPrefix;
  String? stockTransferInvoice;
  Data({
    this.purchasePrefix,
    this.purchaseInvoice,
    this.purchaseDuePrefix,
    this.purchaseDueInvoice,
    this.salePrefix,
    this.saleInvoice,
    this.saleDuePrefix,
    this.saleDueInvoice,
    this.loanPrefix,
    this.loanInvoice,
    this.stockTransferPrefix,
    this.stockTransferInvoice,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        purchasePrefix: json["purchase-prefix"],
        purchaseInvoice: json["purchase-invoice"],
        purchaseDuePrefix: json["purchase-due-prefix"],
        purchaseDueInvoice: json["purchase-due-invoice"],
        salePrefix: json["sale-prefix"],
        saleInvoice: json["sale-invoice"],
        saleDuePrefix: json["sale-due-prefix"],
        saleDueInvoice: json["sale-due-invoice"],
        loanPrefix: json["loan-prefix"],
        loanInvoice: json["loan-invoice"],
        stockTransferPrefix: json["stock-transfer-prefix"],
        stockTransferInvoice: json["stock-transfer-invoice"],
      );

  Map<String, dynamic> toJson() => {
        "purchase-prefix": purchasePrefix,
        "purchase-invoice": purchaseInvoice,
        "purchase-due-prefix": purchaseDuePrefix,
        "purchase-due-invoice": purchaseDueInvoice,
        "sale-prefix": salePrefix,
        "sale-invoice": saleInvoice,
        "sale-due-prefix": saleDuePrefix,
        "sale-due-invoice": saleDueInvoice,
        "loan-prefix": loanPrefix,
        "loan-invoice": loanInvoice,
        "stock-transfer-prefix": stockTransferPrefix,
        "stock-transfer-invoice": stockTransferInvoice,
      };
}

class Message {
  String? message;
  String? alertType;

  Message({
    this.message,
    this.alertType,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        message: json["message"],
        alertType: json["alert-type"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "alert-type": alertType,
      };
}
