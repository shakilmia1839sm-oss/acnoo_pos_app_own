import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_new_product_color_controller.dart';

class AddNewProductColorView extends StatelessWidget {
  const AddNewProductColorView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AddNewProductColorController>(
      init: AddNewProductColorController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('AddNewProductColorView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'AddNewProductColorView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
