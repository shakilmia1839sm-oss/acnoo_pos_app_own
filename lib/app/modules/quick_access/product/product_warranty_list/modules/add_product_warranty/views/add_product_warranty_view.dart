import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_product_warranty_controller.dart';

class AddProductWarrantyView extends StatelessWidget {
  const AddProductWarrantyView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddProductWarrantyController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('AddProductWarrantyView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'AddProductWarrantyView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
