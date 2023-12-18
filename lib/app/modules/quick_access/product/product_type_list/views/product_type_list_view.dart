import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/product_type_list_controller.dart';

class ProductTypeListView extends StatelessWidget {
  const ProductTypeListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductTypeListController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('ProductTypeListView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'ProductTypeListView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
