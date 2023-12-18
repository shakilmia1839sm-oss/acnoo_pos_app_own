import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/product_weight_list_controller.dart';

class ProductWeightListView extends StatelessWidget {
  const ProductWeightListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductWeightListController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('ProductWeightListView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'ProductWeightListView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
