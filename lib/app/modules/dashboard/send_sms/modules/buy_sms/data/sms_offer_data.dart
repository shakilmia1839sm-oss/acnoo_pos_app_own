class AcnooSMSOffers {
  static final List<AcnooSMSOfferModel> smsOffers = [
    AcnooSMSOfferModel(
        smsCount: 500, regularPrice: 200, discountPrice: 150, perSMSCost: 0.20),
    AcnooSMSOfferModel(smsCount: 1000, regularPrice: 300, perSMSCost: 0.20),
    AcnooSMSOfferModel(
        smsCount: 3000,
        regularPrice: 980,
        discountPrice: 900,
        perSMSCost: 0.30),
    AcnooSMSOfferModel(smsCount: 5000, regularPrice: 1500, perSMSCost: 0.30),
    AcnooSMSOfferModel(smsCount: 10000, regularPrice: 3000, perSMSCost: 0.30),
  ];
}

class AcnooSMSOfferModel {
  int smsCount;
  double regularPrice;
  double? discountPrice;
  double perSMSCost;

  AcnooSMSOfferModel(
      {required this.smsCount,
      required this.regularPrice,
      this.discountPrice,
      required this.perSMSCost});
}
