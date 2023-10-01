import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/product_color_list_controller.dart';

class ProductColorListView extends StatelessWidget {
  const ProductColorListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductColorListController>(
      init: ProductColorListController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('ProductColorListView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'ProductColorListView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
