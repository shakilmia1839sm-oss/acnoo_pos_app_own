import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_purchase_return_controller.dart';

class AddPurchaseReturnView extends StatelessWidget {
  const AddPurchaseReturnView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddPurchaseReturnController>(
      init: AddPurchaseReturnController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('AddPurchaseReturnView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'AddPurchaseReturnView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
