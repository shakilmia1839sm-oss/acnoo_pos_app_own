import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/product_warranty_list_controller.dart';

class ProductWarrantyListView extends StatelessWidget {
  const ProductWarrantyListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductWarrantyListController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('ProductWarrantyListView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'ProductWarrantyListView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
