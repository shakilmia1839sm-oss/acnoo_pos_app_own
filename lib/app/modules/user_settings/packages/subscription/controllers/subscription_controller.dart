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

  List<SubscriptionFeaturesModel> tiers = [
    SubscriptionFeaturesModel(
      tier: 'Free',
      features: Features(
        syncDataAcrossDevices: '20',
        createMultipleBranch: '2',
        onlineStore: false,
      ),
    ),
    SubscriptionFeaturesModel(
      tier: 'Standard',
      features: Features(
        syncDataAcrossDevices: '40',
        createMultipleBranch: '8',
        onlineStore: true,
      ),
    ),
    SubscriptionFeaturesModel(
      tier: 'Advanced',
      features: Features(
        syncDataAcrossDevices: 'Unlimited',
        createMultipleBranch: 'Unlimited',
        onlineStore: true,
      ),
    )
  ];

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabTitles.length, vsync: this);
    selectedPackageDuration.value = packageDuration.first;
  }
}

class SubscriptionFeaturesModel {
  final String tier;
  final Features features;
  SubscriptionFeaturesModel({required this.tier, required this.features});
}

class Features {
  final String syncDataAcrossDevices;
  final String createMultipleBranch;
  final bool onlineStore;
  Features({
    required this.syncDataAcrossDevices,
    required this.createMultipleBranch,
    required this.onlineStore,
  });
}
