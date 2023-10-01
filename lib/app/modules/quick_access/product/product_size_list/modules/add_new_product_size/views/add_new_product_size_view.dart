import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_new_product_size_controller.dart';

class AddNewProductSizeView extends StatelessWidget {
  const AddNewProductSizeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewProductSizeController>(
      init: AddNewProductSizeController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('AddNewProductSizeView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'AddNewProductSizeView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
