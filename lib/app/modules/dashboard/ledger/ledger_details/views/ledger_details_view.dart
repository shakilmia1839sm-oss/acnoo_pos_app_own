import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/ledger_details_controller.dart';

class LedgerDetailsView extends GetView<LedgerDetailsController> {
  const LedgerDetailsView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LedgerDetailsView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'LedgerDetailsView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
