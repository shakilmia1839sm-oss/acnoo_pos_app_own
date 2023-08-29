import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/income_report_controller.dart';

class IncomeReportView extends GetView<IncomeReportController> {
  const IncomeReportView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('IncomeReportView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'IncomeReportView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
