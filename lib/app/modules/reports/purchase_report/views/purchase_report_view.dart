import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/purchase_report_controller.dart';

class PurchaseReportView extends GetView<PurchaseReportController> {
  const PurchaseReportView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PurchaseReportView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'PurchaseReportView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
