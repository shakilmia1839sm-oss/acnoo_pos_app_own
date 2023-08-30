import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/add_new_store_controller.dart';

class AddNewStoreView extends GetView<AddNewStoreController> {
  const AddNewStoreView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AddNewStoreView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'AddNewStoreView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
