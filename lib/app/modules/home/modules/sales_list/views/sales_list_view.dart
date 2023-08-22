import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/sales_list_controller.dart';

class SalesListView extends GetView<SalesListController> {
  const SalesListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SalesListView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'SalesListView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
