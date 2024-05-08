import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/return_purchase_report_controller.dart';

class ReturnPurchaseReportView extends StatelessWidget {
  const ReturnPurchaseReportView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReturnPurchaseReportController>(
      init: ReturnPurchaseReportController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('ReturnPurchaseReportView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'ReturnPurchaseReportView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
