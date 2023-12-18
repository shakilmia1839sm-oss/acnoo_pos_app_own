import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/product_capacity_list_controller.dart';

class ProductCapacityListView extends StatelessWidget {
  const ProductCapacityListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductCapacityListController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('ProductCapacityListView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'ProductCapacityListView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
