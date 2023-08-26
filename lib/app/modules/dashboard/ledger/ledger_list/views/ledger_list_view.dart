import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/ledger_list_controller.dart';

class LedgerListView extends GetView<LedgerListController> {
  const LedgerListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LedgerListView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'LedgerListView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
