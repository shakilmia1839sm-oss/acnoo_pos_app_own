import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_sales_controller.dart';

class AddSalesView extends GetView<AddSalesController> {
  const AddSalesView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(titleSpacing: 0, title: Text('Add Sales'), centerTitle: false),
      body: const Center(
        child: Text(
          'AddSalesView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
