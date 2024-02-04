import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/due_collection_report_controller.dart';

class DueCollectionReportView extends GetView<DueCollectionReportController> {
  const DueCollectionReportView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DueCollectionReportView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'DueCollectionReportView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
