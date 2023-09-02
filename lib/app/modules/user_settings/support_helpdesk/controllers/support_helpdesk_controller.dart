import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SupportHelpdeskController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;

  Map<String, String> faqs = {
    "What is a POS system?":
        'Egestas placerat et nec sed. Amet at tellus nisl risus. Sit purus enim feugiat suspendisse morbi duis. Amet vitae ultrices eget nec.',
    "Is a POS system secure?": '',
    "How does a POS system help my business?": '',
    "Can I track inventory with a POS system?": '',
    "What happens if the internet goes down?": '',
  };

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 2, vsync: this);
  }
}
