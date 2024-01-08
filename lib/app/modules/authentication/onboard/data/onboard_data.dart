class AcnooOnboardData {
  static final List<AcnooOnboardItem> onboardItem = [
    AcnooOnboardItem(
      image: 'assets/images/onboard_images/onboard_new_01.png',
      title: 'Acnoo POS',
      subtitle:
          "Manage your product, Sales, Purchases, Stock, due, Loan, Loss/Profit, Ledger, Store.",
    ),
    AcnooOnboardItem(
      image: 'assets/images/onboard_images/onboard_new_02.png',
      title: 'Sales Online Store',
      subtitle:
          "Sale your product with online store also you can manage your order and store  by Mobile.",
    ),
    AcnooOnboardItem(
      image: 'assets/images/onboard_images/onboard_new_03.png',
      title: 'Web  Dashboard',
      subtitle:
          "Efficient Point of Sale System for Smooth work in any business category Transactions",
    )
  ];
}

class AcnooOnboardItem {
  String image;
  String title;
  String subtitle;

  AcnooOnboardItem({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}
