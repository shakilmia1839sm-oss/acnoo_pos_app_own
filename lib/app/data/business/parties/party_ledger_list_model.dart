class PartyLedgerListModel {
  bool? success;
  Message? message;
  Data? data;

  PartyLedgerListModel({
    this.success,
    this.message,
    this.data,
  });

  factory PartyLedgerListModel.fromJson(Map<String, dynamic> json) =>
      PartyLedgerListModel(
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
  int? currentPage;
  List<Datum>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Link>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  String? prevPageUrl;
  int? to;
  int? total;

  Data({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        currentPage: json["current_page"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: json["links"] == null
            ? []
            : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": links == null
            ? []
            : List<dynamic>.from(links!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
      };
}

class Datum {
  int? id;
  String? name;
  String? partyType;
  String? phone;
  String? email;
  num? balance;
  BalanceInfo? balanceInfo;
  num? partyTotalTransaction;
  num? partyTotalDue;
  num? partyTotalPaid;

  Datum({
    this.id,
    this.name,
    this.partyType,
    this.phone,
    this.email,
    this.balance,
    this.balanceInfo,
    this.partyTotalTransaction,
    this.partyTotalDue,
    this.partyTotalPaid,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        partyType: json["party_type"],
        phone: json["phone"],
        email: json["email"],
        balance: json["balance"],
        balanceInfo: json["balance_info"] == null
            ? null
            : BalanceInfo.fromJson(json["balance_info"]),
        partyTotalTransaction: json["party_total_transaction"],
        partyTotalDue: json["party_total_due"],
        partyTotalPaid: json["party_total_paid"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "party_type": partyType,
        "phone": phone,
        "email": email,
        "balance": balance,
        "balance_info": balanceInfo?.toJson(),
        "party_total_transaction": partyTotalTransaction,
        "party_total_due": partyTotalDue,
        "party_total_paid": partyTotalPaid,
      };
}

class BalanceInfo {
  String? openingBalance;
  String? openingBalanceType;

  BalanceInfo({
    this.openingBalance,
    this.openingBalanceType,
  });

  factory BalanceInfo.fromJson(Map<String, dynamic> json) => BalanceInfo(
        openingBalance: json["opening_balance"],
        openingBalanceType: json["opening_balance_type"],
      );

  Map<String, dynamic> toJson() => {
        "opening_balance": openingBalance,
        "opening_balance_type": openingBalanceType,
      };
}

class Link {
  String? url;
  String? label;
  bool? active;

  Link({
    this.url,
    this.label,
    this.active,
  });

  factory Link.fromJson(Map<String, dynamic> json) => Link(
        url: json["url"],
        label: json["label"],
        active: json["active"],
      );

  Map<String, dynamic> toJson() => {
        "url": url,
        "label": label,
        "active": active,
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
