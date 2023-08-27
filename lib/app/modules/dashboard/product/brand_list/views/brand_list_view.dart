import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/brand_list_controller.dart';

class BrandListView extends GetView<BrandListController> {
  const BrandListView({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BrandListView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'BrandListView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
