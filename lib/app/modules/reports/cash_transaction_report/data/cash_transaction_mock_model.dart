class CashTransactionMockModel {
  List<CashTransaction>? data;

  CashTransactionMockModel({
    this.data,
  });

  factory CashTransactionMockModel.fromJson(Map<String, dynamic> json) =>
      CashTransactionMockModel(
        data: json["data"] == null
            ? []
            : List<CashTransaction>.from(
                json["data"]!.map((x) => CashTransaction.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class CashTransaction {
  String? customerName;
  String? txnType;
  DateTime? txnDate;
  int? txnAmount;
  String? transactionMode;
  List<TxnList>? txnList;

  CashTransaction({
    this.customerName,
    this.txnType,
    this.txnDate,
    this.txnAmount,
    this.transactionMode,
    this.txnList,
  });

  factory CashTransaction.fromJson(Map<String, dynamic> json) =>
      CashTransaction(
        customerName: json["customerName"],
        txnType: json["txnType"],
        txnDate:
            json["txnDate"] == null ? null : DateTime.parse(json["txnDate"]),
        txnAmount: json["txnAmount"],
        transactionMode: json["txnMode"],
        txnList: json["txnList"] == null
            ? []
            : List<TxnList>.from(
                json["txnList"]!.map((x) => TxnList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "customerName": customerName,
        "txnType": txnType,
        "txnDate": txnDate?.toIso8601String(),
        "txnAmount": txnAmount,
        "txnMode": transactionMode,
        "txnList": txnList == null
            ? []
            : List<dynamic>.from(txnList!.map((x) => x.toJson())),
      };
}

class TxnList {
  String? invoiceNumber;
  int? amount;

  TxnList({
    this.invoiceNumber,
    this.amount,
  });

  factory TxnList.fromJson(Map<String, dynamic> json) => TxnList(
        invoiceNumber: json["invoiceNumber"],
        amount: json["amount"],
      );

  Map<String, dynamic> toJson() => {
        "invoiceNumber": invoiceNumber,
        "amount": amount,
      };
}
