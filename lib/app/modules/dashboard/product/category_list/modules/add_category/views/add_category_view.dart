import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_category_controller.dart';

class AddCategoryView extends GetView<AddCategoryController> {
  const AddCategoryView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AddCategoryView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AddCategoryView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
