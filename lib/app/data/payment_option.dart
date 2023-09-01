class AcnooPaymentMethods {
  List<AcnooPaymentInfo> paymentOptions = [
    AcnooPaymentInfo(
        imageUrl: 'assets/images/payment_images/paypal.png',
        title: 'Paypal',
        isConnedted: true),
    AcnooPaymentInfo(
        imageUrl: 'assets/images/payment_images/stripe.png',
        title: 'Stripe',
        isConnedted: false),
    AcnooPaymentInfo(
        imageUrl: 'assets/images/payment_images/paytm.png',
        title: 'Paytm',
        isConnedted: false),
    AcnooPaymentInfo(
        imageUrl: 'assets/images/payment_images/razorpay.png',
        title: 'Razorpay',
        isConnedted: false),
    AcnooPaymentInfo(
        imageUrl: 'assets/images/payment_images/paystack.png',
        title: 'Paystack',
        isConnedted: false),
    AcnooPaymentInfo(
        imageUrl: 'assets/images/payment_images/flutterwave.png',
        title: 'Flutterwave',
        isConnedted: false),
    AcnooPaymentInfo(
        imageUrl: 'assets/images/payment_images/sslcommerz.png',
        title: 'SSL Commerce',
        isConnedted: false),
    AcnooPaymentInfo(
        imageUrl: 'assets/images/payment_images/payonline.png',
        title: 'Payonline',
        isConnedted: false),
    AcnooPaymentInfo(
        imageUrl: 'assets/images/payment_images/bkash.png',
        title: 'bKash',
        isConnedted: false),
    AcnooPaymentInfo(
        imageUrl: 'assets/images/payment_images/card.png',
        title: 'Card',
        isConnedted: false),
  ];
}

class AcnooPaymentInfo {
  String imageUrl;
  String title;
  bool isConnedted;

  AcnooPaymentInfo({
    required this.imageUrl,
    required this.title,
    required this.isConnedted,
  });
}
