import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_purchase_controller.dart';

class AddPurchaseView extends GetView<AddPurchaseController> {
  const AddPurchaseView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AddPurchaseView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AddPurchaseView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
