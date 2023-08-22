class AcnooOnboardData {
  static final List<AcnooOnboardItem> onboardItem = [
    AcnooOnboardItem(
        image: 'assets/images/onboard_images/onboard_01.png',
        title: 'Easy to use mobile pos',
        subtitle:
            "Acnoo POS app is free, easy to use. In fact, it's one of the best  POS systems around the world.."),
    AcnooOnboardItem(
        image: 'assets/images/onboard_images/onboard_02.png',
        title: 'Choose your features ',
        subtitle:
            "Features are the important part which makes Acnoo  POS different from traditional solutions. "),
    AcnooOnboardItem(
        image: 'assets/images/onboard_images/onboard_03.png',
        title: 'All business solutions',
        subtitle:
            "Acnoo POS is a complete business solution with stock, account, sales, expense & loss/profit.")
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
