import 'package:get/get.dart';

class NotificationController extends GetxController {
  RxList<AcnooNotificationModel> notificationList = <AcnooNotificationModel>[
    AcnooNotificationModel(
        title: 'Package alarm',
        description:
            'Lorem ipsum dolor sit amet, consectetur adip gravi iscing elit. Ultricies gravida scelerisque arcu facilisis duis in.',
        date: 'Today - 11:25 PM'),
    AcnooNotificationModel(
        title: 'Package confirmed',
        description:
            'Lorem ipsum dolor sit amet, consectetur adip gravi iscing elit. Ultricies gravida scelerisque arcu facilisis duis in.',
        date: 'Today - 11:25 PM'),
  ].obs;

  RxBool dontDisturb = false.obs;
}

class AcnooNotificationModel {
  String title;
  String description;
  String date;

  AcnooNotificationModel({
    required this.title,
    required this.description,
    required this.date,
  });
}
