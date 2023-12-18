import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_product_capacity_controller.dart';

class AddProductCapacityView extends StatelessWidget {
  const AddProductCapacityView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddProductCapacityController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('AddProductCapacityView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'AddProductCapacityView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
