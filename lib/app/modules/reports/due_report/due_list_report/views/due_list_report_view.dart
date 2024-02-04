import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/due_list_report_controller.dart';

class DueListReportView extends GetView<DueListReportController> {
  const DueListReportView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DueListReportView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'DueListReportView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
