class SalesLossProfitModel {
  bool? success;
  Message? message;
  SalesLossProfitModelData? data;

  SalesLossProfitModel({this.success, this.message, this.data});

  factory SalesLossProfitModel.fromJson(Map<String, dynamic> json) =>
      SalesLossProfitModel(
        success: json["success"],
        message:
            json["message"] == null ? null : Message.fromJson(json["message"]),
        data: json["data"] == null
            ? null
            : SalesLossProfitModelData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message?.toJson(),
        "data": data?.toJson(),
      };
}

class SalesLossProfitModelData {
  DataData? data;
  Pagination? pagination;

  SalesLossProfitModelData({this.data, this.pagination});

  factory SalesLossProfitModelData.fromJson(Map<String, dynamic> json) =>
      SalesLossProfitModelData(
        data: json["data"] == null ? null : DataData.fromJson(json["data"]),
        pagination: json["pagination"] == null
            ? null
            : Pagination.fromJson(json["pagination"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
        "pagination": pagination?.toJson(),
      };
}

class DataData {
  num? overallTotalSale;
  num? overallTotalPaid;
  num? overallTotalDue;
  num? overallTotalProfit;
  num? overallTotalLoss;
  List<LossProfit>? lossProfit;

  DataData({
    this.overallTotalSale,
    this.overallTotalPaid,
    this.overallTotalDue,
    this.overallTotalProfit,
    this.overallTotalLoss,
    this.lossProfit,
  });

  factory DataData.fromJson(Map<String, dynamic> json) => DataData(
        overallTotalSale: json["overall_total_sale"],
        overallTotalPaid: json["overall_total_paid"],
        overallTotalDue: json["overall_total_due"],
        overallTotalProfit: json["overall_total_profit"]?.toDouble(),
        overallTotalLoss: json["overall_total_loss"],
        lossProfit: json["loss_profit"] == null
            ? []
            : List<LossProfit>.from(
                json["loss_profit"]!.map((x) => LossProfit.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "overall_total_sale": overallTotalSale,
        "overall_total_paid": overallTotalPaid,
        "overall_total_due": overallTotalDue,
        "overall_total_profit": overallTotalProfit,
        "overall_total_loss": overallTotalLoss,
        "loss_profit": lossProfit == null
            ? []
            : List<dynamic>.from(lossProfit!.map((x) => x.toJson())),
      };
}

class LossProfit {
  int? id;
  int? businessId;
  int? partyId;
  String? prefix;
  String? invoice;
  num? grandTotal;
  num? paidAmount;
  num? dueAmount;
  num? payableDueAmount;
  DateTime? saleDate;
  num? saleDetailsSumProfit;
  num? saleDetailsSumLoss;
  Party? party;
  List<SaleDetail>? saleDetails;

  LossProfit({
    this.id,
    this.businessId,
    this.partyId,
    this.prefix,
    this.invoice,
    this.grandTotal,
    this.paidAmount,
    this.dueAmount,
    this.payableDueAmount,
    this.saleDate,
    this.saleDetailsSumProfit,
    this.saleDetailsSumLoss,
    this.party,
    this.saleDetails,
  });

  factory LossProfit.fromJson(Map<String, dynamic> json) => LossProfit(
        id: json["id"],
        businessId: json["business_id"],
        partyId: json["party_id"],
        prefix: json["prefix"],
        invoice: json["invoice"],
        grandTotal: json["grand_total"],
        paidAmount: json["paid_amount"],
        dueAmount: json["due_amount"],
        payableDueAmount: json["payable_due_amount"],
        saleDate: json["sale_date"] == null
            ? null
            : DateTime.parse(json["sale_date"]),
        saleDetailsSumProfit: json["sale_details_sum_profit"]?.toDouble(),
        saleDetailsSumLoss: json["sale_details_sum_loss"],
        party: json["party"] == null ? null : Party.fromJson(json["party"]),
        saleDetails: json["sale_details"] == null
            ? []
            : List<SaleDetail>.from(
                json["sale_details"]!.map((x) => SaleDetail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_id": businessId,
        "party_id": partyId,
        "prefix": prefix,
        "invoice": invoice,
        "grand_total": grandTotal,
        "paid_amount": paidAmount,
        "due_amount": dueAmount,
        "payable_due_amount": payableDueAmount,
        "sale_date": saleDate?.toIso8601String(),
        "sale_details_sum_profit": saleDetailsSumProfit,
        "sale_details_sum_loss": saleDetailsSumLoss,
        "party": party?.toJson(),
        "sale_details": saleDetails == null
            ? []
            : List<dynamic>.from(saleDetails!.map((x) => x.toJson())),
      };
}

class Party {
  int? id;
  String? name;
  String? phone;
  String? email;

  Party({this.id, this.name, this.phone, this.email});

  factory Party.fromJson(Map<String, dynamic> json) => Party(
        id: json["id"],
        name: json["name"],
        phone: json["phone"],
        email: json["email"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "phone": phone,
        "email": email,
      };
}

class SaleDetail {
  int? id;
  int? saleId;
  int? productId;
  int? quantity;
  int? freeQuantity;
  num? purchasePrice;
  num? salePrice;
  num? discount;
  String? discountType;
  num? totalPrice;
  num? lossProfit;
  List<String>? serialNo;
  Product? product;

  SaleDetail({
    this.id,
    this.saleId,
    this.productId,
    this.quantity,
    this.freeQuantity,
    this.purchasePrice,
    this.salePrice,
    this.discount,
    this.discountType,
    this.totalPrice,
    this.lossProfit,
    this.serialNo,
    this.product,
  });

  factory SaleDetail.fromJson(Map<String, dynamic> json) => SaleDetail(
        id: json["id"],
        saleId: json["sale_id"],
        productId: json["product_id"],
        quantity: json["quantity"],
        freeQuantity: json["free_quantity"],
        purchasePrice: json["purchase_price"],
        salePrice: json["sale_price"],
        discount: json["discount"],
        discountType: json["discount_type"],
        totalPrice: json["total_price"],
        lossProfit: json["loss_profit"]?.toDouble(),
        serialNo: json["serial_no"] == null
            ? []
            : List<String>.from(json["serial_no"]!.map((x) => x)),
        product:
            json["product"] == null ? null : Product.fromJson(json["product"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sale_id": saleId,
        "product_id": productId,
        "quantity": quantity,
        "free_quantity": freeQuantity,
        "purchase_price": purchasePrice,
        "sale_price": salePrice,
        "discount": discount,
        "discount_type": discountType,
        "total_price": totalPrice,
        "loss_profit": lossProfit,
        "serial_no":
            serialNo == null ? [] : List<dynamic>.from(serialNo!.map((x) => x)),
        "product": product?.toJson(),
      };
}

class Product {
  int? id;
  String? name;
  String? skuCode;

  Product({this.id, this.name, this.skuCode});

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        name: json["name"],
        skuCode: json["sku_code"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "sku_code": skuCode,
      };
}

class Pagination {
  int? total;
  int? perPage;
  int? currentPage;
  int? lastPage;
  int? from;
  int? to;

  Pagination({
    this.total,
    this.perPage,
    this.currentPage,
    this.lastPage,
    this.from,
    this.to,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
        total: json["total"],
        perPage: json["per_page"],
        currentPage: json["current_page"],
        lastPage: json["last_page"],
        from: json["from"],
        to: json["to"],
      );

  Map<String, dynamic> toJson() => {
        "total": total,
        "per_page": perPage,
        "current_page": currentPage,
        "last_page": lastPage,
        "from": from,
        "to": to,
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
