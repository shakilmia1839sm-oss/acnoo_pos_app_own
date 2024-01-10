import '../../../../data/business/due_list/due_list_model.dart' show DueCollect;

class DueData {
  final String? partyName;
  final int partyID;
  final num partyBalance;
  final String? invoiceID;
  final DateTime? invoiceDate;
  final num totalAmount;
  final num paidAmount;
  final num dueAmount;
  final List<DueCollect> history;
  final DueType dueType;
  DueData({
    this.partyName,
    required this.partyID,
    required this.partyBalance,
    this.invoiceID,
    this.invoiceDate,
    required this.totalAmount,
    required this.paidAmount,
    required this.dueAmount,
    required this.history,
    required this.dueType,
  });
}

enum DueType { SALES, PURCHASE, INSTALLMENT }
