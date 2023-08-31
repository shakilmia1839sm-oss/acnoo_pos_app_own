import 'package:get/get.dart';

class OrderDetailsController extends GetxController {
  List<String> orderStatus = [
    "Pending",
    "Confirmed",
    "Delivered",
    "Canceled",
  ];
  RxString selectedStatus = ''.obs;

  List<String> paymentStatus = [
    "Unpaid",
    "Paid",
  ];
  RxString selectedPaymentStatus = ''.obs;

  List<String> deliveryTimes = [
    "10:30:00 AM - 11:30:00 AM",
    "12:30:00 PM - 2:00:00 PM",
    "05:30:00 PM - 06:30:00 PM",
    "10:30:00 PM - 11:30:00 PM",
  ];
  RxString selectedDeliveryTime = ''.obs;

  Map<String, String> deliveryInfo = {
    "Customer Name": 'Shaidul Islma',
    "Address": '152 E 118th Street New York, New York, 10035',
    "Phone Number": '07303798839',
    "Email Address": 'infor@gmail..com',
  };

  Map<String, String> orderStatusOverview() {
    return {
      "Status": selectedStatus.value,
      "Payment Method ": 'Cash on delivery',
      "Payment Status": selectedPaymentStatus.value,
      "Date & Time": '12 Jun 2023 - 10:30:40AM',
      "Payment by": 'N/A',
    };
  }

  @override
  void onInit() {
    super.onInit();
    selectedStatus.value = orderStatus.first;
    selectedPaymentStatus.value = paymentStatus.first;
    selectedDeliveryTime.value = deliveryTimes.first;
  }
}
