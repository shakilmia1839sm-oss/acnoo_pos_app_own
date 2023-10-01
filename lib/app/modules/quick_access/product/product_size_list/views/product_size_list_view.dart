import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/product_size_list_controller.dart';

class ProductSizeListView extends StatelessWidget {
  const ProductSizeListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductSizeListController>(
      init: ProductSizeListController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('ProductSizeListView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'ProductSizeListView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
