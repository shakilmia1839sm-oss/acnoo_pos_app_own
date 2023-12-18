import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_product_type_controller.dart';

class AddProductTypeView extends StatelessWidget {
  const AddProductTypeView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddProductTypeController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('AddProductTypeView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'AddProductTypeView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
