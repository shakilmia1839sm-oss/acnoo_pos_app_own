// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubscriptionController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  final bool fromSettings = Get.arguments;

  List<String> tabTitles = [
    "Mobile",
    "Mobile + Desktop",
    "Desktop",
  ];
  List<String> packageDuration = [
    "3 Month",
    "1 Year",
    "3 Years",
  ];
  RxString selectedPackageDuration = ''.obs;

  Map<String, Map<String, dynamic>> packages = {
    'Standard': {
      'price': 100,
      'discountPrice': 80,
    },
    'Advanced': {
      'price': 300,
      'discountPrice': 250,
    }
  };
  late Rx<MapEntry<String, Map<String, dynamic>>> selectedPackage;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabTitles.length, vsync: this);
    selectedPackageDuration.value = packageDuration.first;

    selectedPackage = packages.entries.first.obs;
  }
}
