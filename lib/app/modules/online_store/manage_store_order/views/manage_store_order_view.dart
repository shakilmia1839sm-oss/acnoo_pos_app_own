import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/manage_store_order_controller.dart';

class ManageStoreOrderView extends GetView<ManageStoreOrderController> {
  const ManageStoreOrderView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ManageStoreOrderView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ManageStoreOrderView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
