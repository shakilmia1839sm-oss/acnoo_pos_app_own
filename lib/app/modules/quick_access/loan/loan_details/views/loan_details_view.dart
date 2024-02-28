import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/loan_details_controller.dart';

class LoanDetailsView extends GetView<LoanDetailsController> {
  const LoanDetailsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LoanDetailsView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'LoanDetailsView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
