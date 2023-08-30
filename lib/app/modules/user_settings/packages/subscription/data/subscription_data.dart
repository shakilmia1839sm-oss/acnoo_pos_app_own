class AcnooSubscriptionFeatures {
  static List<AcnooSubscriptionFeaturesModel> features = [
    AcnooSubscriptionFeaturesModel(
      icon: 'assets/images/subscription_images/icon/icon01.png',
      title: 'Free Lifetime Update',
      details:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Natoque aliquet et, cur eget. Tellus sapien odio aliq.',
      image: 'assets/images/subscription_images/detail01.png',
    ),
    AcnooSubscriptionFeaturesModel(
      icon: 'assets/images/subscription_images/icon/icon02.png',
      title: 'Android & iOS App Support',
      details:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Natoque aliquet et, cur eget. Tellus sapien odio aliq.',
      image: 'assets/images/subscription_images/detail02.png',
    ),
    AcnooSubscriptionFeaturesModel(
      icon: 'assets/images/subscription_images/icon/icon03.png',
      title: 'Premium Customer Support',
      details:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Natoque aliquet et, cur eget. Tellus sapien odio aliq.',
      image: 'assets/images/subscription_images/detail03.png',
    ),
    AcnooSubscriptionFeaturesModel(
      icon: 'assets/images/subscription_images/icon/icon04.png',
      title: 'Custom Invoice Branding',
      details:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Natoque aliquet et, cur eget. Tellus sapien odio aliq.',
      image: 'assets/images/subscription_images/detail04.png',
    ),
    AcnooSubscriptionFeaturesModel(
      icon: 'assets/images/subscription_images/icon/icon05.png',
      title: 'Unlimited Usage',
      details:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Natoque aliquet et, cur eget. Tellus sapien odio aliq.',
      image: 'assets/images/subscription_images/detail05.png',
    ),
    AcnooSubscriptionFeaturesModel(
      icon: 'assets/images/subscription_images/icon/icon06.png',
      title: 'Free Data Backup',
      details:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Natoque aliquet et, cur eget. Tellus sapien odio aliq.',
      image: 'assets/images/subscription_images/detail06.png',
    ),
  ];

  static List<AcnooSubscriptionModel> subscription = [
    AcnooSubscriptionModel(duration: '1 Month', regularPrice: 350),
    AcnooSubscriptionModel(
        duration: '1 Year',
        regularPrice: 1550,
        salePrice: 1350,
        unlockFeature: 'Mobile App+ Desktop'),
    AcnooSubscriptionModel(
        duration: 'Lifetime',
        regularPrice: 3000,
        salePrice: 2499,
        unlockFeature: 'Full Access of Everything')
  ];
}

class AcnooSubscriptionFeaturesModel {
  String icon;
  String title;
  String details;
  String image;

  AcnooSubscriptionFeaturesModel({
    required this.icon,
    required this.title,
    required this.details,
    required this.image,
  });
}

class AcnooSubscriptionModel {
  String? unlockFeature;
  String duration;
  double regularPrice;
  double? salePrice;

  AcnooSubscriptionModel(
      {this.unlockFeature,
      required this.duration,
      required this.regularPrice,
      this.salePrice});
}
