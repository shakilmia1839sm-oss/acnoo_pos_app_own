import 'dart:convert';

class DueListModel {
    bool? success;
    Message? message;
    Data? data;

    DueListModel({
        this.success,
        this.message,
        this.data,
    });

    factory DueListModel.fromRawJson(String str) => DueListModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory DueListModel.fromJson(Map<String, dynamic> json) => DueListModel(
        success: json["success"],
        message: json["message"] == null ? null : Message.fromJson(json["message"]),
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
    List<DueData>? data;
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

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        currentPage: json["current_page"],
        data: json["data"] == null ? [] : List<DueData>.from(json["data"]!.map((x) => DueData.fromJson(x))),
        firstPageUrl: json["first_page_url"],
        from: json["from"],
        lastPage: json["last_page"],
        lastPageUrl: json["last_page_url"],
        links: json["links"] == null ? [] : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
        nextPageUrl: json["next_page_url"],
        path: json["path"],
        perPage: json["per_page"],
        prevPageUrl: json["prev_page_url"],
        to: json["to"],
        total: json["total"],
    );

    Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "first_page_url": firstPageUrl,
        "from": from,
        "last_page": lastPage,
        "last_page_url": lastPageUrl,
        "links": links == null ? [] : List<dynamic>.from(links!.map((x) => x.toJson())),
        "next_page_url": nextPageUrl,
        "path": path,
        "per_page": perPage,
        "prev_page_url": prevPageUrl,
        "to": to,
        "total": total,
    };
}

class DueData {
    int? id;
    int? businessId;
    int? userId;
    int? partyId;
    int? warehouseId;
    String? invoice;
    int? totalAmount;
    int? discountPercent;
    int? discount;
    double? vatPercent;
    double? vatAmount;
    double? grandTotal;
    int? paidAmount;
    double? dueAmount;
    int? interestRate;
    int? interestAmount;
    int? payableDueAmount;
    double? dueInstallmentAmount;
    int? paymentTypeId;
    int? bankId;
    int? transactionid;
    DateTime? saleDate;
    String? dueInstallmentDate;
    int? numInstallment;
    int? installmentAmount;
    int? installmentTypeId;
    List<String>? daysId;
    String? note;
    String? image;
    String? saleStatus;
    String? creditCash;
    String? paidStatus;
    int? reward;
    int? status;
    DateTime? createdAt;
    DateTime? updatedAt;
    DateTime? deletedAt;
    int? laravelThroughKey;
    Party? party;
    List<DueCollect>? dueCollects;

    DueData({
        this.id,
        this.businessId,
        this.userId,
        this.partyId,
        this.warehouseId,
        this.invoice,
        this.totalAmount,
        this.discountPercent,
        this.discount,
        this.vatPercent,
        this.vatAmount,
        this.grandTotal,
        this.paidAmount,
        this.dueAmount,
        this.interestRate,
        this.interestAmount,
        this.payableDueAmount,
        this.dueInstallmentAmount,
        this.paymentTypeId,
        this.bankId,
        this.transactionid,
        this.saleDate,
        this.dueInstallmentDate,
        this.numInstallment,
        this.installmentAmount,
        this.installmentTypeId,
        this.daysId,
        this.note,
        this.image,
        this.saleStatus,
        this.creditCash,
        this.paidStatus,
        this.reward,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.laravelThroughKey,
        this.party,
        this.dueCollects,
    });

    factory DueData.fromRawJson(String str) => DueData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory DueData.fromJson(Map<String, dynamic> json) => DueData(
        id: json["id"],
        businessId: json["business_id"],
        userId: json["user_id"],
        partyId: json["party_id"],
        warehouseId: json["warehouse_id"],
        invoice: json["invoice"],
        totalAmount: json["total_amount"],
        discountPercent: json["discount_percent"],
        discount: json["discount"],
        vatPercent: json["vat_percent"]?.toDouble(),
        vatAmount: json["vat_amount"]?.toDouble(),
        grandTotal: json["grand_total"]?.toDouble(),
        paidAmount: json["paid_amount"],
        dueAmount: json["due_amount"]?.toDouble(),
        interestRate: json["interest_rate"],
        interestAmount: json["interest_amount"],
        payableDueAmount: json["payable_due_amount"],
        dueInstallmentAmount: json["due_installment_amount"]?.toDouble(),
        paymentTypeId: json["payment_type_id"],
        bankId: json["bank_id"],
        transactionid: json["transactionid"],
        saleDate: json["sale_date"] == null ? null : DateTime.parse(json["sale_date"]),
        dueInstallmentDate: json["due_installment_date"],
        numInstallment: json["num_installment"],
        installmentAmount: json["installment_amount"],
        installmentTypeId: json["installment_type_id"],
        daysId: json["days_id"] == null ? [] : List<String>.from(json["days_id"]!.map((x) => x)),
        note: json["note"],
        image: json["image"],
        saleStatus: json["sale_status"],
        creditCash: json["credit_cash"],
        paidStatus: json["paid_status"],
        reward: json["reward"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"] == null ? null : DateTime.parse(json["deleted_at"]),
        laravelThroughKey: json["laravel_through_key"],
        party: json["party"] == null ? null : Party.fromJson(json["party"]),
        dueCollects: json["due_collects"] == null ? [] : List<DueCollect>.from(json["due_collects"]!.map((x) => DueCollect.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "user_id": userId,
        "party_id": partyId,
        "warehouse_id": warehouseId,
        "invoice": invoice,
        "total_amount": totalAmount,
        "discount_percent": discountPercent,
        "discount": discount,
        "vat_percent": vatPercent,
        "vat_amount": vatAmount,
        "grand_total": grandTotal,
        "paid_amount": paidAmount,
        "due_amount": dueAmount,
        "interest_rate": interestRate,
        "interest_amount": interestAmount,
        "payable_due_amount": payableDueAmount,
        "due_installment_amount": dueInstallmentAmount,
        "payment_type_id": paymentTypeId,
        "bank_id": bankId,
        "transactionid": transactionid,
        "sale_date": saleDate?.toIso8601String(),
        "due_installment_date": dueInstallmentDate,
        "num_installment": numInstallment,
        "installment_amount": installmentAmount,
        "installment_type_id": installmentTypeId,
        "days_id": daysId == null ? [] : List<dynamic>.from(daysId!.map((x) => x)),
        "note": note,
        "image": image,
        "sale_status": saleStatus,
        "credit_cash": creditCash,
        "paid_status": paidStatus,
        "reward": reward,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
        "laravel_through_key": laravelThroughKey,
        "party": party?.toJson(),
        "due_collects": dueCollects == null ? [] : List<dynamic>.from(dueCollects!.map((x) => x.toJson())),
    };
}

class DueCollect {
    int? id;
    int? saleId;
    int? userId;
    String? invoice;
    int? paymentTypeId;
    double? amount;
    DateTime? collectDate;
    String? note;
    int? bankId;
    String? transactionid;
    String? image;
    int? status;
    DateTime? createdAt;
    DateTime? updatedAt;
    DateTime? deletedAt;

    DueCollect({
        this.id,
        this.saleId,
        this.userId,
        this.invoice,
        this.paymentTypeId,
        this.amount,
        this.collectDate,
        this.note,
        this.bankId,
        this.transactionid,
        this.image,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
    });

    factory DueCollect.fromRawJson(String str) => DueCollect.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory DueCollect.fromJson(Map<String, dynamic> json) => DueCollect(
        id: json["id"],
        saleId: json["sale_id"],
        userId: json["user_id"],
        invoice: json["invoice"],
        paymentTypeId: json["payment_type_id"],
        amount: json["amount"]?.toDouble(),
        collectDate: json["collect_date"] == null ? null : DateTime.parse(json["collect_date"]),
        note: json["note"],
        bankId: json["bank_id"],
        transactionid: json["transactionid"],
        image: json["image"],
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"] == null ? null : DateTime.parse(json["deleted_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": saleId,
        "user_id": userId,
        "invoice": invoice,
        "payment_type_id": paymentTypeId,
        "amount": amount,
        "collect_date": collectDate?.toIso8601String(),
        "note": note,
        "bank_id": bankId,
        "transactionid": transactionid,
        "image": image,
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "deleted_at": deletedAt?.toIso8601String(),
    };
}

class Party {
    int? id;
    int? businessId;
    String? name;
    String? email;
    String? phone;
    String? partyType;
    String? address;
    int? balance;
    int? creditLimit;
    BalanceInfo? balanceInfo;
    DateTime? date;
    String? image;
    String? nidPassportImage;
    List<Reference>? reference;
    int? status;
    DateTime? createdAt;
    DateTime? updatedAt;
    int? totalAmount;
    int? totalPaid;
    int? totalDue;

    Party({
        this.id,
        this.businessId,
        this.name,
        this.email,
        this.phone,
        this.partyType,
        this.address,
        this.balance,
        this.creditLimit,
        this.balanceInfo,
        this.date,
        this.image,
        this.nidPassportImage,
        this.reference,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.totalAmount,
        this.totalPaid,
        this.totalDue,
    });

    factory Party.fromRawJson(String str) => Party.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Party.fromJson(Map<String, dynamic> json) => Party(
        id: json["id"],
        businessId: json["business_id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        partyType: json["party_type"],
        address: json["address"],
        balance: json["balance"],
        creditLimit: json["credit_limit"],
        balanceInfo: json["balance_info"] == null ? null : BalanceInfo.fromJson(json["balance_info"]),
        date: json["date"] == null ? null : DateTime.parse(json["date"]),
        image: json["image"],
        nidPassportImage: json["nid_passport_image"],
        reference: json["reference"] == null ? [] : List<Reference>.from(json["reference"]!.map((x) => Reference.fromJson(x))),
        status: json["status"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
        totalAmount: json["total-amount"],
        totalPaid: json["total-paid"],
        totalDue: json["total-due"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "name": name,
        "email": email,
        "phone": phone,
        "party_type": partyType,
        "address": address,
        "balance": balance,
        "credit_limit": creditLimit,
        "balance_info": balanceInfo?.toJson(),
        "date": date?.toIso8601String(),
        "image": image,
        "nid_passport_image": nidPassportImage,
        "reference": reference == null ? [] : List<dynamic>.from(reference!.map((x) => x.toJson())),
        "status": status,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
        "total-amount": totalAmount,
        "total-paid": totalPaid,
        "total-due": totalDue,
    };
}

class BalanceInfo {
    String? openingBalance;
    String? openingBalanceType;

    BalanceInfo({
        this.openingBalance,
        this.openingBalanceType,
    });

    factory BalanceInfo.fromRawJson(String str) => BalanceInfo.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory BalanceInfo.fromJson(Map<String, dynamic> json) => BalanceInfo(
        openingBalance: json["opening_balance"],
        openingBalanceType: json["opening_balance_type"],
    );

    Map<String, dynamic> toJson() => {
        "opening_balance": openingBalance,
        "opening_balance_type": openingBalanceType,
    };
}

class Reference {
    String? name;
    String? phone;
    String? email;
    String? address;
    String? nidPassImage;

    Reference({
        this.name,
        this.phone,
        this.email,
        this.address,
        this.nidPassImage,
    });

    factory Reference.fromRawJson(String str) => Reference.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Reference.fromJson(Map<String, dynamic> json) => Reference(
        name: json["name"],
        phone: json["phone"],
        email: json["email"],
        address: json["address"],
        nidPassImage: json["nid_pass_image"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "phone": phone,
        "email": email,
        "address": address,
        "nid_pass_image": nidPassImage,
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

    factory Link.fromRawJson(String str) => Link.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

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
