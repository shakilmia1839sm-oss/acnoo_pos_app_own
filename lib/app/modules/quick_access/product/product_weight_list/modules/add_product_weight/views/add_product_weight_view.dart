import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_product_weight_controller.dart';

class AddProductWeightView extends StatelessWidget {
  const AddProductWeightView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddProductWeightController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('AddProductWeightView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'AddProductWeightView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
