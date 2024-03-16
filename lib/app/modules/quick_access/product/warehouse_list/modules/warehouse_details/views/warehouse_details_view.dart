import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/warehouse_details_controller.dart';

class WarehouseDetailsView extends StatelessWidget {
  const WarehouseDetailsView({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<WarehouseDetailsController>(
      init: WarehouseDetailsController(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: const Text('WarehouseDetailsView'),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            'WarehouseDetailsView is working',
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}
