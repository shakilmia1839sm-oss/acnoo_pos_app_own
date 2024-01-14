import '../../../../data/business/due_list/due_list_model.dart'
    show DueCollect, DueParty;

class DueData {
  final DueParty? party;
  final int? invoiceID;
  final String? invoiceNumber;
  final DateTime? invoiceDate;
  final num? totalAmount;
  final num? paidAmount;
  final num? totalPaidAmount;
  final num? dueAmount;
  final List<DueCollect>? history;
  final DueType dueType;
  DueData({
    this.party,
    this.invoiceID,
    this.invoiceNumber,
    this.invoiceDate,
    this.totalAmount,
    this.paidAmount,
    this.totalPaidAmount,
    this.dueAmount,
    this.history,
    required this.dueType,
  });

  factory DueData.fromJson(Map<String, dynamic> json) => DueData(
        party: json["party"] == null ? null : DueParty.fromJson(json["party"]),
        invoiceID: json["invoice_id"],
        invoiceNumber: json['invoice_number'],
        invoiceDate: json["invoice_date"] == null
            ? null
            : DateTime.parse(json["invoice_date"]),
        totalAmount: json["total_amount"],
        paidAmount: json["paid_amount"],
        totalPaidAmount: json["total_paid_amount"],
        dueAmount: json["due_amount"],
        history: json["history"] == null
            ? []
            : List<DueCollect>.from(
                json["history"].map((x) => DueCollect.fromJson(x))),
        dueType:
            DueType.values.firstWhere((e) => e.toString() == json["due_type"]),
      );

  Map<String, dynamic> toJson() => {
        "party": party?.toJson(),
        "invoice_id": invoiceID,
        "invoice_number": invoiceNumber,
        "invoice_date": invoiceDate?.toIso8601String(),
        "total_amount": totalAmount,
        "paid_amount": paidAmount,
        "total_paid_amount": totalPaidAmount,
        "due_amount": dueAmount,
        "history": history == null
            ? []
            : List<dynamic>.from(history!.map((x) => x.toJson())),
        "due_type": dueType.name,
      };
}

enum DueType { SALES, PURCHASE, INSTALLMENT }
