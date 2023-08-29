import 'package:electronics_pos/app/data/customer_demo.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LossProfitInfoController extends GetxController {
  late AcnooDemoCustomer customer;
  ScrollController scrollController = ScrollController();

  List<String> header = [
    "Product",
    "Quantity",
    "Profit",
    "Loss",
  ];

  List<Map<String, dynamic>> products = [
    {
      'title': 'Baseus 4 in 1 Hub',
      'quantity': 3,
      'profit': 0,
      'loss': 15,
      'date': DateTime.now(),
      'time': DateTime.now(),
    },
    {
      'title': 'Oraimo Charger 18w',
      'quantity': 2,
      'profit': 20,
      'loss': 0,
      'date': DateTime.now(),
      'time': DateTime.now(),
    },
    {
      'title': 'AirPod Pro',
      'quantity': 5,
      'profit': 100,
      'loss': 0,
      'date': DateTime.now(),
      'time': DateTime.now(),
    },
  ];

  @override
  void onInit() {
    super.onInit();
    customer = Get.arguments['customer'];
  }
}
