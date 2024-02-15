import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/daily_collection_report_controller.dart';

class DailyCollectionReportView
    extends GetView<DailyCollectionReportController> {
  const DailyCollectionReportView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DailyCollectionReportView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'DailyCollectionReportView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
