import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/product_model_list_controller.dart';

class ProductBrandModelListView extends StatelessWidget {
  const ProductBrandModelListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductBrandModelListController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(title: Text('Model List')),
        body: const Center(
          child: Text(
            'ProductBrandModelListView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
