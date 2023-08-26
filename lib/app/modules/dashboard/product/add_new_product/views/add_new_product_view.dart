import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_new_product_controller.dart';

class AddNewProductView extends GetView<AddNewProductController> {
  const AddNewProductView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AddNewProductView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AddNewProductView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
